From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectl autocompletion does not work with ohMyZsh
Date: Fri, 24 Jan 2020 17:10:38 +0000
Message-ID: <78424.c578218208@nixpkgs.nixlore.dev>
In-Reply-To: <78424@nixpkgs.nixlore.dev>
References: <78424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78424#issuecomment-578218208
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-info -m`

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.89, NixOS, 19.09.1936.e6391b4389e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1936.e6391b4389e, nixos-unstable-20.03pre210300.05626cc86b8"`
 - channels(gui): `"nixos-19.09.1936.e6391b4389e, nixos-unstable-20.03pre210300.05626cc86b8, nixpkgs-19.09.1936.e6391b4389e"`
 - nixpkgs: `/home/gui/.nix-defexpr/channels/nixpkgs`
```


`nixos-option programs.zsh.enableCompletion`

```
Value:
true

Default:
true

Example:


Description:

"Enable zsh completion for all interactive zsh shells.\n"

Declared by:
  "/home/gui/.nix-defexpr/channels/nixpkgs/nixos/modules/programs/zsh/zsh.nix"

Defined by:
  "/home/gui/.nix-defexpr/channels/nixpkgs/nixos/modules/programs/zsh/zsh.nix"
```
