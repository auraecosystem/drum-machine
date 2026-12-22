aca sandbox create `
  --disk ubuntu `
  --label name=my-first-sandbox

aca sandbox exec -l name=my-first-sandbox -c "echo 'Hello from ACA Sandbox.'"

aca sandbox delete -l name=my-first-sandbox --yes
