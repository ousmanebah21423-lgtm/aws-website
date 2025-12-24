$bucketName = "ousmane-website-" + (Get-Date -UFormat %s)
aws s3 mb s3://$bucketName --region us-east-2
aws s3 cp ..\website s3://$bucketName --recursive
aws s3 website s3://$bucketName --index-document index.html
Write-Host "Website uploaded to S3 bucket: $bucketName"
