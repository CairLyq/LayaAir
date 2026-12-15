#if !defined(BakeBoneAnimSampler_lib)
    #define BakeBoneAnimSampler_lib

mat4 loadBakedMatMatrix(float FramePos, float boneIndices, float offset)
{
    int pixelPos = int(FramePos + boneIndices * 4.0);
    int textureSizeInt = int(u_SimpleAnimatorTextureSize);
    
    int startX = pixelPos % textureSizeInt;
    int startY = pixelPos / textureSizeInt;
    
    // texelFetch 最低环境要求：  WebGL 2.0 / OpenGL ES 3.0+ 
    // 如果出现 WebGL 1.0 的环境，用内置版本宏（__VERSION__）来进行条件编译 #if defined(GL_ES) && __VERSION__ >= 300
    vec4 mat0row = texelFetch(u_SimpleAnimatorTexture, ivec2(startX + 0, startY), 0);
    vec4 mat1row = texelFetch(u_SimpleAnimatorTexture, ivec2(startX + 1, startY), 0);
    vec4 mat2row = texelFetch(u_SimpleAnimatorTexture, ivec2(startX + 2, startY), 0);
    vec4 mat3row = texelFetch(u_SimpleAnimatorTexture, ivec2(startX + 3, startY), 0);
    
    mat4 m = mat4(
        mat0row.x, mat0row.y, mat0row.z, mat0row.w,
        mat1row.x, mat1row.y, mat1row.z, mat1row.w,
        mat2row.x, mat2row.y, mat2row.z, mat2row.w,
        mat3row.x, mat3row.y, mat3row.z, mat3row.w
    );
    return m;
}

#endif // BakeBoneAnimSampler_lib