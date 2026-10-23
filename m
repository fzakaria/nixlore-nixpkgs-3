From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-ef: 10.0.9 -> 11.0.1
Date: Fri, 23 Oct 2026 18:01:49 +0000
Message-ID: <544608.c6371434016@nixpkgs.nixlore.dev>
In-Reply-To: <544608@nixpkgs.nixlore.dev>
References: <544608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544608#issuecomment-6371434016
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023180149.mRoICB8osdXQIMSKGij1gemJ-EPxQav97aweJVsNtIw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 544608`
Commit: [`dd3b65994c9d9c0ee6ff2db1fab45c7e546e0ca0`](https://github.com/NixOS/nixpkgs/commit/dd3b65994c9d9c0ee6ff2db1fab45c7e546e0ca0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd3b65994c9d9c0ee6ff2db1fab45c7e546e0ca0..pull/544608/head))
Merge: [`de213c41bb37d64116e346f2d3897d8aa537d1d7`](https://github.com/NixOS/nixpkgs/commit/de213c41bb37d64116e346f2d3897d8aa537d1d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39999290340/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h73sypgi89adwk4bgydab3psh1ai5b4-dotnet-ef-10.0.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pyw1p39fzzwa4wfqbcix62x8kkd6msh-dotnet-ef-10.0.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dotnet-ef

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dotnet-ef

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dotnet-ef
