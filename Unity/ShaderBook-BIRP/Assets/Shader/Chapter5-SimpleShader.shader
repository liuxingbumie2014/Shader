Shader "Unity Shaders Book/Chapter 5/Simple Shader"
{
    Properties
    {
        _Color ("Color Tint",Color) = (1.0,1.0,1.0,1.0)
    }
    
    SubShader
    {
        Pass
        {
            CGPROGRAM
            //#pragma 指定顶点、片元着色器 入口函数
            #pragma vertex vert
            #pragma fragment frag
            //包含了最常使用的帮助函数、宏和结构体等
            #include "UnityCG.cginc"
            
            // 在CG 代码中,我们需要定义一个与属性名称和类型都匹配的变量
            fixed4 _Color;

            struct a2v
            {
                // POSITION 语义告诉 Unity,用模型空间的顶点坐标填充 vertex 变量
                float4 vertex:POSITION;
                // NORMAL 语义告诉 Unity,用模型空间的法线方向填充 normal 变量
                float3 normal:NORMAL;
                // TEXCOORDO 语义告诉 Unity,用模型的第一套纹理坐标填充 texcoord 变量
                float4 texcoord:TEXCOORD0;
            };
            
            struct v2f
            {
                //float 最高精度，用于世界坐标、复杂数学计算
                //SV_POSITION 语义告诉Unity，为裁剪空间中的顶点坐标
                float4 pos:SV_POSITION;
                //fixed 低精度，用于颜色、简单光照结果
                fixed3 color:COLOR0;
            };

            //SV_POSITION 顶点着色器的输出是裁剪空间中的顶点坐标
            //float4 vert(float4 pos:POSITION) : SV_POSITION
            v2f vert(a2v v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                //把法线转化为rgb颜色，用于可视化法线
                //normal范围为-1 -> 1;rgb颜色 范围为 0 -> 1
                o.color = v.normal * 0.5 + fixed3(0.5,0.5,0.5);
                return o;
            }
            
            //SV_Target 告诉渲染器,把用户的输出颜色存储到一个渲染目标(render target)中,这里将输出到默认的帧缓存
            fixed4 frag(v2f i) : SV_Target
            {
                return fixed4(i.color * _Color.rgb,1.0);
                // return fixed4(1.0, 1.0, 1.0, 1.0);
                // return fixed4(0, 0, 0, 0);
            }
            ENDCG
        }
    }
}
