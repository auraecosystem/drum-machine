git clone --depth 1 --filter=blob:none --sparse \
  https://github.com/microsoft/azure-container-apps.git /tmp/aca
cd /tmp/aca && git sparse-checkout set plugin

mkdir -p .claude/skills/aca-sandboxes
cp -r /tmp/aca/plugin/skills/sandboxes/* .claude/skills/aca-sandboxes/
