local mp = require("oppw4_modkit")
if mp.patch == nil then
  error("persistent_power: this oppw4_modkit has no patch(); install the one built with oppw4-modkit's patch layout")
end
mp.patch("edits.toml")
print("persistent_power: edits queued from edits.toml")
