# RouterBase Chocolatey Package

This repository contains the Chocolatey package for the RouterBase CLI.

[RouterBase](https://routerbase.com) provides an OpenAI-compatible API gateway at `https://routerbase.com/v1`.

## Install

After the package is approved on Chocolatey:

```powershell
choco install routerbase
```

## Usage

```powershell
$env:ROUTERBASE_API_KEY = "your_routerbase_api_key"
routerbase chat "Explain RouterBase in one sentence."
routerbase models
```

## Links

- [RouterBase](https://routerbase.com)
- [RouterBase docs](https://docs.routerbase.com/)
- [RouterBase CLI source](https://github.com/RouterBase/routerbase-cli)

## Publishing

Set the `CHOCOLATEY_API_KEY` repository secret, then run the `Publish to Chocolatey` workflow.
