// Upgrade NOTE: replaced 'mul(UNITY_MATRIX_MVP,*)' with 'UnityObjectToClipPos(*)'

Shader "Unity Shaders Book/Chapter 5/Simple Shader"
{
    SubShader
    {
        Pass
        {
            CGPROGRAM
            //#pragma 指定顶点、片元着色器 入口函数
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            //POSITION 让unity把模型的顶点坐标填充到输入参数v中
            //SV_POSITION 顶点着色器的输出是裁剪空间中的顶点坐标
            float4 vert(float4 v : POSITION) : SV_POSITION
            {
                return UnityObjectToClipPos(v);
            }

            //SV_Target 告诉渲染器,把用户的输出颜色存储到一个渲染目标(render target)中,这里将输出到默认的帧缓存
            fixed4 frag() : SV_Target
            {
                return fixed4(1.0, 1.0, 1.0, 1.0);
                // return fixed4(0, 0, 0, 0);
            }
            ENDCG
        }
    }
}
