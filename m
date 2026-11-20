From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-dns-server: 1.4.1 -> 1.7.0
Date: Fri, 20 Nov 2026 23:41:14 +0000
Message-ID: <590269.c7053378540@nixpkgs.nixlore.dev>
In-Reply-To: <590269@nixpkgs.nixlore.dev>
References: <590269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590269#issuecomment-7053378540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120234114.p_HUix3ErTY2CKeUfsK7lgN8O3shPzgs6VBH5BzlekM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590269`
Commit: [`e0ebad758a00912d201765cad7350fb3e3d9ff63`](https://github.com/NixOS/nixpkgs/commit/e0ebad758a00912d201765cad7350fb3e3d9ff63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0ebad758a00912d201765cad7350fb3e3d9ff63..pull/590269/head))
Merge: [`e036c88f9991515449e95e8692978e55006434bb`](https://github.com/NixOS/nixpkgs/commit/e036c88f9991515449e95e8692978e55006434bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44832768257/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/48vsi669lzypyrhm50vvajy8mcgabxsb-iroh-relay-1.5.0 \
  /nix/store/9dc5m2yhb2r9imc6axml8kf5lrf9580q-iroh-dns-server-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mgp9w7pv593wh2m7761djnnrid4dc4w-iroh-dns-server-1.5.0 \
  /nix/store/0k6igf49d9vlky65s2fhnry5cnb64zn0-iroh-relay-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gszw2qs79ma7jgb9kgj4g5jmmapdlklk-iroh-relay-1.5.0 \
  /nix/store/2xb0nbv0gi2r7hmn6z0x53g5yr8ziszp-iroh-dns-server-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- iroh-relay
- iroh-dns-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- iroh-dns-server
- iroh-relay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- iroh-dns-server
- iroh-relay
