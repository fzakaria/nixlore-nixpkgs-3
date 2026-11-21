From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jicofo: 1.0-1205 -> 1.0-1251
Date: Sat, 21 Nov 2026 21:50:46 +0000
Message-ID: <591355.c7069760391@nixpkgs.nixlore.dev>
In-Reply-To: <591355@nixpkgs.nixlore.dev>
References: <591355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591355#issuecomment-7069760391
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121215046.FXoHiXoGxeTTr4oajRpPotr6stA4pqA4f1jzpyKYn5Q@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591355`
Commit: [`c1c3523060696f1824000af56a44ebf97f10bb5d`](https://github.com/NixOS/nixpkgs/commit/c1c3523060696f1824000af56a44ebf97f10bb5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1c3523060696f1824000af56a44ebf97f10bb5d..pull/591355/head))
Merge: [`3e75ba7847cd0cc4aa361982461fbd2fa70b7176`](https://github.com/NixOS/nixpkgs/commit/3e75ba7847cd0cc4aa361982461fbd2fa70b7176)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953466727/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6lwv24kq83bng0b59rccyxc4kkfdix4-jicofo-1.0-1233
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fba1dfhkpf191mrx4isw9lb5b4lvl82r-jicofo-1.0-1233
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jicofo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jicofo
