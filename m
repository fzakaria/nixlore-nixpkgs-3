From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shpool: 0.11.0 -> 0.11.8
Date: Fri, 23 Oct 2026 11:38:35 +0000
Message-ID: <552795.c6364008896@nixpkgs.nixlore.dev>
In-Reply-To: <552795@nixpkgs.nixlore.dev>
References: <552795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552795#issuecomment-6364008896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023113835.s1tIyxFUm5dZYV5KTp7D5f0AfONKMXqGyHht4Wt082Q@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552795`
Commit: [`929747cd602c510f89c77d7dee3975170b80113a`](https://github.com/NixOS/nixpkgs/commit/929747cd602c510f89c77d7dee3975170b80113a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/929747cd602c510f89c77d7dee3975170b80113a..pull/552795/head))
Merge: [`7fa9cfb1dab0b2012c1aa866d76cc3aef2dfdc61`](https://github.com/NixOS/nixpkgs/commit/7fa9cfb1dab0b2012c1aa866d76cc3aef2dfdc61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39945689497/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm298vw51i5jdfrzm88d6hmsxhlc6vzg-shpool-0.11.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dl1px26bbhwaq0cnc9mkxqqlvr81hv3w-shpool-0.11.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shpool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shpool

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shpool
