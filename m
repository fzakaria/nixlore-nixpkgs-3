From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: 1.300074.1 -> 1.300076.0
Date: Sun, 15 Nov 2026 00:25:26 +0000
Message-ID: <588029.c6886556746@nixpkgs.nixlore.dev>
In-Reply-To: <588029@nixpkgs.nixlore.dev>
References: <588029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588029#issuecomment-6886556746
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115002526.oEAnJ4OpjaTDuCzLw2jBapgug2IJkur5s0mXw8BD0xE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588029`
Commit: [`43a021efc1bbc1428164bee369b0f9deed20ff87`](https://github.com/NixOS/nixpkgs/commit/43a021efc1bbc1428164bee369b0f9deed20ff87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43a021efc1bbc1428164bee369b0f9deed20ff87..pull/588029/head))
Merge: [`deb6014f0dc68debe2a83f785ef64fb473d7a1a5`](https://github.com/NixOS/nixpkgs/commit/deb6014f0dc68debe2a83f785ef64fb473d7a1a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655946624/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5wqkcwcgpjp5zhqy9ga54lysk9c8w01-amazon-cloudwatch-agent-1.300075.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4p4zfnj2wz6jxvyvdni65awk8yzzdixk-amazon-cloudwatch-agent-1.300075.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzd8hpd1vd5rnx6na4sgyfgh0j2gam95-amazon-cloudwatch-agent-1.300075.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-cloudwatch-agent
