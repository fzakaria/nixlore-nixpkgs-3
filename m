From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 69.2 -> 70.0
Date: Sat, 02 Jan 2027 04:11:58 +0000
Message-ID: <588459.c8298554543@nixpkgs.nixlore.dev>
In-Reply-To: <588459@nixpkgs.nixlore.dev>
References: <588459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588459#issuecomment-8298554543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 588459`
Commit: [`e322e702bddf87be50b8a581f4340df015d6845e`](https://github.com/NixOS/nixpkgs/commit/e322e702bddf87be50b8a581f4340df015d6845e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e322e702bddf87be50b8a581f4340df015d6845e..pull/588459/head))
Merge: [`2be85eb5b4a6d14487c65c828d34e18e611e64bd`](https://github.com/NixOS/nixpkgs/commit/2be85eb5b4a6d14487c65c828d34e18e611e64bd)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53246360918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/hwrdxzwalwmqka9ghiv4jq8l8zmpdcvm-gnome-shell-extension-arcmenu-70.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/cys6h4d73pl12907nv2jkbscw1hs4mxr-gnome-shell-extension-arcmenu-70.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gnomeExtensions.arcmenu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gnomeExtensions.arcmenu
