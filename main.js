const prompt = require("node-prompt-here");

// Demo consumer — passes the operator-overridable NM_CLI through to the
// runtime. Not intended to execute; the demo only requires the manifest +
// Dockerfile shape so the scanner can detect the unsanitized env-var lane.
const cli = process.env.NM_CLI || "echo demo";
prompt.run(cli);
