From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anders: 5.0.0 -> 5.12.1
Date: Sat, 31 Oct 2026 05:12:40 +0000
Message-ID: <517959.c6539427774@nixpkgs.nixlore.dev>
In-Reply-To: <517959@nixpkgs.nixlore.dev>
References: <517959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517959#issuecomment-6539427774
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031051240.p2_Pba9kJ-L19GbFBkVM9qoN_1J_BcrUKPqtvD3fYbk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 517959 --eval local`
Commit: [`3d7adb9093de7c00f35348b6ece1a9496dd56a12`](https://github.com/NixOS/nixpkgs/commit/3d7adb9093de7c00f35348b6ece1a9496dd56a12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d7adb9093de7c00f35348b6ece1a9496dd56a12..pull/517959/head))
Merge: [`f9fe085e9de62a202e2b7516bfda4d0cbf5dccbd`](https://github.com/NixOS/nixpkgs/commit/f9fe085e9de62a202e2b7516bfda4d0cbf5dccbd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41170036091/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mh2ak7dkhsfywdxh326iqv9dbzzdhgmb-ocaml5.5.1-anders-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzrbmhgzpc7c02njkfzlkdczqsm0jmp3-ocaml5.5.1-anders-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7gzi808kvgqh7a7w52mk55n9j9hyw5g-ocaml5.5.1-anders-5.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anders

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anders

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anders
