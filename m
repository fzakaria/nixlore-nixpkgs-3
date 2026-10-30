From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-platform-tools: 1.57 -> 1.59
Date: Fri, 30 Oct 2026 13:54:11 +0000
Message-ID: <577712.c6524501094@nixpkgs.nixlore.dev>
In-Reply-To: <577712@nixpkgs.nixlore.dev>
References: <577712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577712#issuecomment-6524501094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030135411.sFrH-xA_1oyNLTC3M_BBpEKwh5Tsu0UIbvYwkfQiyig@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577712`
Commit: [`a92cd2effb76137dab4351b6ccf1a236732315d7`](https://github.com/NixOS/nixpkgs/commit/a92cd2effb76137dab4351b6ccf1a236732315d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a92cd2effb76137dab4351b6ccf1a236732315d7..pull/577712/head))
Merge: [`a44bf9fd0aadeb8e17529c78be2419084dd9c119`](https://github.com/NixOS/nixpkgs/commit/a44bf9fd0aadeb8e17529c78be2419084dd9c119)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41066258876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28a4pfxn4kikm3l0jl0sjm66gbm0abpy-solana-platform-tools-1.58
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8m2jp3dn9g1c77cyvcrip7kkdhcp0pb-solana-platform-tools-1.58
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsyrmaa52v6693mh6nmamjgf7xzan1j6-solana-platform-tools-1.58
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- solana-platform-tools (solana-platform-tools_157)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- solana-platform-tools (solana-platform-tools_157)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- solana-platform-tools (solana-platform-tools_157)
