From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-network: 33.1.0 -> 34.0.0
Date: Sat, 24 Oct 2026 22:40:46 +0000
Message-ID: <539144.c6390447115@nixpkgs.nixlore.dev>
In-Reply-To: <539144@nixpkgs.nixlore.dev>
References: <539144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539144#issuecomment-6390447115
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024224046.p0WS8lM28xPrv5R2Eq3LGVNT-3-HfHQ7_O1KuOjPcUg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539144`
Commit: [`3c8cb8e05b36bb67f5b405e8cca8abe190ea7c09`](https://github.com/NixOS/nixpkgs/commit/3c8cb8e05b36bb67f5b405e8cca8abe190ea7c09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c8cb8e05b36bb67f5b405e8cca8abe190ea7c09..pull/539144/head))
Merge: [`6dca49a25127cfe65f44d5eac72dd3ed58f0151c`](https://github.com/NixOS/nixpkgs/commit/6dca49a25127cfe65f44d5eac72dd3ed58f0151c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40134812746/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7c2rwlnll99sl6p3r4h4hiqh8frabrj-python3.14-azure-mgmt-network-33.1.0 \
  /nix/store/1s4p758xxim185d9clx6mgq5wdk9c9yj-prowler-5.45.0 \
  /nix/store/nz28hm35c4gfabwwcl0v0jkv563cnmw5-prowler-5.45.0-dist \
  /nix/store/rysnc7d7d1n8x35ljhqcfdfh1nhcw7ar-scoutsuite-5.14.0-dist \
  /nix/store/fb6b9kwkmhv5vln35962r9n806wkkch3-python3.13-azure-mgmt-network-33.1.0 \
  /nix/store/ljf80gix5zmjcjlv74jq6i7sx5gxfk8q-python3.13-azure-mgmt-network-33.1.0-dist \
  /nix/store/xj840xmw6p36gsij737r3ksppki42zr6-azurefox-1.5.0 \
  /nix/store/ly68wqz8p0ncdypglxp8h4cyx1d40wm4-scoutsuite-5.14.0 \
  /nix/store/z3yrwm2qczj1qz6d54sskpwciffr84zx-azurefox-1.5.0-dist \
  /nix/store/i7v1z1dwl2ln5l37nv1jaiv7lpn7yj8z-python3.14-azure-mgmt-network-33.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/awsgi2lyxg05q1i4h4id5b8n0r02y55s-azurefox-1.5.0-dist \
  /nix/store/s4xf6dwlw8yih480g76qhl0c69g3896d-azurefox-1.5.0 \
  /nix/store/5h9408rsbg6z4ni1wc1rdazsa0lxddmj-python3.13-azure-mgmt-network-33.1.0-dist \
  /nix/store/kf739lvf0525xbbxg6rnacxy45y497h9-scoutsuite-5.14.0-dist \
  /nix/store/51g02w4gvcvaqdfmwrjx7lgcry107ajj-scoutsuite-5.14.0 \
  /nix/store/q23dy469fcy8196310m5m7dvxsx23dgi-python3.13-azure-mgmt-network-33.1.0 \
  /nix/store/ljjdq0sca3x9k8pddvr19w5v3vqnhlmj-python3.14-azure-mgmt-network-33.1.0-dist \
  /nix/store/g2q1fpmxhp2ha24zzjvs0cbh20q6i2ni-python3.14-azure-mgmt-network-33.1.0 \
  /nix/store/acf7iawj6wf3fn1vq4xmi5nqm22054jm-prowler-5.45.0-dist \
  /nix/store/h1zapj9acafyhwh5z5bdvv8iwrv3xma6-prowler-5.45.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98i42jl0jxdspwqnllfj0p4i41fvd6al-azurefox-1.5.0 \
  /nix/store/qz9mlav79rm9l5ygb7z8wmff0hgbmxd0-scoutsuite-5.14.0 \
  /nix/store/1f2cfb0ylxc9md1yxj443q4ys0r1ba39-prowler-5.45.0-dist \
  /nix/store/mz78ca7aqlb8vjjax9733za3l2angqja-prowler-5.45.0 \
  /nix/store/a42nv69qiwmqk9480d7dq4vw2cqkssd6-scoutsuite-5.14.0-dist \
  /nix/store/xlfc8gfn6z3h7crbrii3q1zaz794lzbd-python3.14-azure-mgmt-network-33.1.0-dist \
  /nix/store/alsqciyvzy5lnyzyqv8hkvdi94i9hh1z-python3.14-azure-mgmt-network-33.1.0 \
  /nix/store/xgvqb5lynbq5v16m1xwf9bxqyyffpwv0-python3.13-azure-mgmt-network-33.1.0-dist \
  /nix/store/0054gdhivx0843df1fdm6zxfa5dcx3jm-azurefox-1.5.0-dist \
  /nix/store/02m24zjpg6smbxkr4s5y1rr3jg7wg4bh-python3.13-azure-mgmt-network-33.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.azure-mgmt-network
- python314Packages.azure-mgmt-network
- azurefox
- scoutsuite
- prowler

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.azure-mgmt-network
- azurefox
- python314Packages.azure-mgmt-network
- scoutsuite
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- azurefox
- prowler
- python313Packages.azure-mgmt-network
- python314Packages.azure-mgmt-network
- scoutsuite
