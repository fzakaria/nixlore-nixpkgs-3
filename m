From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-dataproc: 5.31.0 -> 5.35.0
Date: Sun, 25 Oct 2026 10:20:58 +0000
Message-ID: <577615.c6396438538@nixpkgs.nixlore.dev>
In-Reply-To: <577615@nixpkgs.nixlore.dev>
References: <577615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577615#issuecomment-6396438538
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025102058.TtCYuMzJn2vDb651ekVnmNk4C7GKCcSGjrtI-RXCVLA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577615`
Commit: [`899beac51c7b710d042b2b340968ebcf088645d3`](https://github.com/NixOS/nixpkgs/commit/899beac51c7b710d042b2b340968ebcf088645d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/899beac51c7b710d042b2b340968ebcf088645d3..pull/577615/head))
Merge: [`a09f2e0c65dc37dbafbf1e498277c99e9b9b681c`](https://github.com/NixOS/nixpkgs/commit/a09f2e0c65dc37dbafbf1e498277c99e9b9b681c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40183676123/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgw73b3sdqv3a09j7f8kngj6j2ymc8di-python3.14-google-cloud-dataproc-5.32.0-dist \
  /nix/store/xqs6kljwalrj47kd97m3zhqzgjhbdj3h-python3.13-google-cloud-dataproc-5.32.0 \
  /nix/store/gg5paxxjcrx2rfa26vm1iggrvjs2azaf-python3.13-google-cloud-dataproc-5.32.0-dist \
  /nix/store/9b06p2c6wmdbncqkimcsgzzv5mmhpywg-python3.14-google-cloud-dataproc-5.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7g64zmjyqysnzw5zkx4cxcjy7s1q7a5-python3.14-google-cloud-dataproc-5.32.0-dist \
  /nix/store/99p0a9vgmvxdnpaip4qs4nzlsqkql45k-python3.14-google-cloud-dataproc-5.32.0 \
  /nix/store/rglq4fb9wd53gp84lna3h5k87fq4abq0-python3.13-google-cloud-dataproc-5.32.0-dist \
  /nix/store/5lnrsl9vq2a6rc5w354xpjsbz58fm53v-python3.13-google-cloud-dataproc-5.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsvv26z6n2hmkn8ganpdj9px30qqxlhy-python3.13-google-cloud-dataproc-5.32.0-dist \
  /nix/store/v1qd4f54dcrqvi4izd2myqz5l6pn676h-python3.14-google-cloud-dataproc-5.32.0-dist \
  /nix/store/rln9lxnykavnz9dh1hyizc0kfikrxmvi-python3.14-google-cloud-dataproc-5.32.0 \
  /nix/store/0cygvph8hy1kp63n6rwg4976fw5w3l3j-python3.13-google-cloud-dataproc-5.32.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.dbt-bigquery

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-dataproc
- python313Packages.google-cloud-dataproc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.dbt-bigquery

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-dataproc
- python313Packages.google-cloud-dataproc

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.dbt-bigquery

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-dataproc
- python314Packages.google-cloud-dataproc
