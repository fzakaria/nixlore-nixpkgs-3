From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: 2026.9.2.14 -> 2026.12.4.15
Date: Fri, 30 Oct 2026 05:59:27 +0000
Message-ID: <580407.c6516117670@nixpkgs.nixlore.dev>
In-Reply-To: <580407@nixpkgs.nixlore.dev>
References: <580407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580407#issuecomment-6516117670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030055927.euHQBLR9DAOBpNc3wYVLNpHbgKq7gaMpO6zx0BX88kE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580407`
Commit: [`1ad2ef0d18897fe6c5f0a61e963219ce521b7e21`](https://github.com/NixOS/nixpkgs/commit/1ad2ef0d18897fe6c5f0a61e963219ce521b7e21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ad2ef0d18897fe6c5f0a61e963219ce521b7e21..pull/580407/head))
Merge: [`7c31332c49676a788823ca43f7af8301e6765fa0`](https://github.com/NixOS/nixpkgs/commit/7c31332c49676a788823ca43f7af8301e6765fa0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011125894/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7j8awzvb2045vf2v6cw25jj051g06g7a-python3.13-coinmetrics-api-client-2026.10.23.19-dist \
  /nix/store/vl5sailpsns0plyy7k5sc8prk4aiz7hp-python3.14-coinmetrics-api-client-2026.10.23.19 \
  /nix/store/zs893409ri925dqns4b1pwnvmij0knir-python3.13-coinmetrics-api-client-2026.10.23.19 \
  /nix/store/g88v9wg123fg022wq5k8ib48pn5vl9np-python3.14-coinmetrics-api-client-2026.10.23.19-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4abi1xw4pwgsb9p8n11i4wj1hdqvyfq-python3.14-coinmetrics-api-client-2026.10.23.19 \
  /nix/store/8pk7s27a17nv60506l7a0f4ydixgkqia-python3.13-coinmetrics-api-client-2026.10.23.19-dist \
  /nix/store/j3fd1kd988ch0sj1wwrnnvr27nx4pa0k-python3.13-coinmetrics-api-client-2026.10.23.19 \
  /nix/store/mv8yrx3mlzi5lyibi3vazf0qp3wpqa9b-python3.14-coinmetrics-api-client-2026.10.23.19-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfjmgf9324d32y4gbs8npbma7j39q903-python3.14-coinmetrics-api-client-2026.10.23.19 \
  /nix/store/d8hb3pxaxf4vjss1pblf8mrms4xammv7-python3.13-coinmetrics-api-client-2026.10.23.19 \
  /nix/store/7jsrybinh5q8sjcfwzb4is40nrca6i00-python3.13-coinmetrics-api-client-2026.10.23.19-dist \
  /nix/store/fbv1i3czjl13044l53hp7xya84lby68b-python3.14-coinmetrics-api-client-2026.10.23.19-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.coinmetrics-api-client
- python313Packages.coinmetrics-api-client

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.coinmetrics-api-client
- python313Packages.coinmetrics-api-client

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.coinmetrics-api-client
- python314Packages.coinmetrics-api-client
