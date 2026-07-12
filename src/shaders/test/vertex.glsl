uniform vec2 uFrequency;
uniform float uTime;

varying vec2 vUv;
varying float vElevation;

void main()
{
    vec4 modelPosition = modelMatrix * vec4(position, 1.0);

    float elevation = sin(modelPosition.x * uFrequency.x + uTime) * 0.1; // Calculate elevation based on sine wave
    elevation += sin(modelPosition.y * uFrequency.y + uTime) * 0.1; // Add a sine wave effect based on y-coordinate

    modelPosition.z += elevation; // Apply the elevation to the z-coordinate

    vec4 viewPosition = viewMatrix * modelPosition;
    vec4 projectedPosition = projectionMatrix * viewPosition;

    gl_Position = projectedPosition;

// The following lines pass the UV coordinates and elevation to the fragment shader
    vUv = uv;
    vElevation = elevation;
}