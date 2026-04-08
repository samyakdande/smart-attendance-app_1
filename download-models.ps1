$jsonUrl = "https://github.com/vladmandic/face-api/raw/main/models/ssd_mobilenetv1_model-descriptor.json"
$weightsUrl = "https://github.com/vladmandic/face-api/raw/main/models/ssd_mobilenetv1_model-weights.bin"
$destFolder = "assets/models"

Invoke-WebRequest -Uri $jsonUrl -OutFile "$destFolder/model.json"
Invoke-WebRequest -Uri $weightsUrl -OutFile "$destFolder/model.weights.bin"

Write-Host "Models downloaded successfully." 