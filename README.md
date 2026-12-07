# VtuberDif Studio

Aplicación de avatares **VRM (0.x / 1.0)** construida sobre **[Motor-dif](https://github.com/kiritodif-cloud/Motor-dif)**, optimizada para PCs de bajos recursos, con tracking facial y de manos por webcam en tiempo real.

## Características
- **Tracking Facial Nativo (ONNX + Windows Media Foundation)**: cabeza (Pitch/Yaw/Roll), parpadeo independiente, **seguimiento de mirada (iris)**, sonrisa y calibración con lentes.
- **Tracking de Manos y 5 Dedos (Experimental)**: IK analítica de 2 huesos, profundidad 3D, rotación 3D de palma/muñeca y flexión individual de los 5 dedos. Carga diferida (0% CPU/RAM cuando está desactivado).
- **Lipsync por Micrófono**: análisis por formantes en tiempo real para las 5 vocales (`aa`, `ih`, `ou`, `ee`, `oh`) con selector de dispositivo, ganancia y noise gate.
- **VMC (UDP)**: receptor OSC en puerto `39539`.
- **Optimización para PC de bajos recursos**: perfiles *Ultra Bajo* (30 FPS, sin sombras ni contornos MToon, SpringBone a 1/2 Hz, tracking a 15 FPS), *Equilibrado* y *Alta Calidad*.
- **Listo para OBS**: presets de *Chroma Verde*, *Chroma Azul*, *Chroma Magenta* y color personalizado sin viñeta ni bloom, más tecla `H` para ocultar la interfaz.
- **Atajos personalizables y persistencia automática** en `vtuber_prefs.json`.

## Compilar desde Motor-dif
Desde el repositorio `Motor-dif`:
```powershell
$env:MOTOR_DIF_APP_ICON = "ruta\a\VtuberDif\assets\icon.ico"
$env:MOTOR_DIF_APP_NAME = "VtuberDif Studio"
cargo build --release
```
