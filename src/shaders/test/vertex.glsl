uniform mat4 projectionMatrix;
uniform mat4 viewMatrix;
uniform mat4 modelMatrix;

attribute vec3 position;

void main()
{
    vec2 foo = vec2(1.0, 2.0);
    vec3 purple = vec3(foo, 0.0);
    vec2 bar = purple.xy;
    
    gl_Position = projectionMatrix * viewMatrix * modelMatrix * vec4(position, 1.0);
}