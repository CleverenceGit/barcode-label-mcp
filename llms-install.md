# Installing the Cleverence Label MCP server (for AI agents)

These steps are for an AI agent, such as Cline, that sets up this server for a user.

## 1. Check Node.js

The server needs Node.js 20 or later. Run `node --version`. If it is missing or older, ask the
user to install Node.js from https://nodejs.org first.

## 2. Add the server to the MCP settings

There is nothing to clone or build. The server runs from npm with `npx`.

Add this entry to the `mcpServers` object of the MCP settings file. For Cline, that file is
`cline_mcp_settings.json`.

```json
{
  "mcpServers": {
    "cleverence-label": {
      "command": "npx",
      "args": ["-y", "@cleverence/barcode-label-mcp"]
    }
  }
}
```

On Windows, if the client can't start `npx` directly, use `cmd` instead:

```json
{
  "mcpServers": {
    "cleverence-label": {
      "command": "cmd",
      "args": ["/c", "npx", "-y", "@cleverence/barcode-label-mcp"]
    }
  }
}
```

Don't ask the user for an API key. The server doesn't need one at install time.

## 3. Connect the user's account

1. Call the `connect` tool. It returns a link and a confirmation code.
2. Show the link to the user and ask them to open it. They can sign in or create a free
   Cleverence Label account, then click "Connect".
3. When the user says they have approved it, call `finish_connecting`. The server saves its key on
   the user's computer, so this happens only once.

If the user already has an API key, you can put it in the settings instead, and skip this step:

```json
"env": { "CLEVERENCE_LABEL_DESIGN_KEY": "<the user's key>" }
```

## 4. Check that it works

These tools work before the account is connected:

- `connection_status` says whether the server has a key.
- `get_design_schema` returns the JSON Schema for a label design.

After connecting, `whoami` shows the account and plan, and `list_designs` lists the user's label
designs.
