//漫反射
Shader "Unity Shaders Book/Chapter 6/Diffuse Vertex-Level"
{
    Properties
    {
        //漫反射颜色
        _Diffuse ("Diffuse", Color) = (1, 1, 1, 1)
    }
    //针对不同硬件/渲染环境，提供一套Shader实现
    SubShader
    {
        //渲染通道，一次渲染过程
        Pass
        {
            //标签
            Tags
            {
                "LightMode" = "ForwardBase"
            }

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            #include "Lighting.cginc"

            fixed4 _Diffuse;

            struct a2v
            {
                float4 vertex:POSITION;
                float3 normal:NORMAL;
            };

            struct v2f
            {
                float4 pos:SV_POSITION;
                fixed3 color:COLOR;
            };

            v2f vert(a2v v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                //环境光
                fixed3 ambient = UNITY_LIGHTMODEL_AMBIENT.xyz;
                
                 // float3 v，float数组，容量为3
                // mul(v,mat),v被视为行向量，1X3
                // mul(mat,v),v被视为列向量，3X1
                
                //平移不会改变向量方向，所以可以截取为3x3矩阵
                // float3x3 mat = unity_WorldToObject;
                
                //变换后的法线 =（M逆）T * v.normal
                //Shader 编程中：mul(v, M) == mul(transpose(M), v)
                //normal = mul((unity_ObjectToWorld逆)T，v.normal）
                //normal = mul((unity_WorldToObject)T，v.normal）= mul(v.normal,unity_WorldToObject)
                // float3 normal = mul(v.normal,mat);
                // fixed3 worldNormal = normalize(normal);
                
                fixed3 worldNormal = UnityObjectToWorldNormal(v.normal);
                
                // 假设场景只有一个光源，且该光源类型为平行光
                //获取世界空间下的 光照方向
                fixed3 worldLight = normalize(_WorldSpaceLightPos0.xyz);
                
                //saturate 将参数截取至[0,1]范围内
                fixed3 diffuse = _LightColor0.rgb * _Diffuse.rgb * saturate(dot(worldNormal,worldLight));
                o.color = diffuse + ambient;
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                return fixed4(i.color,1.0);
            }
            ENDCG
        }
    }
    Fallback "Diffuse"
}