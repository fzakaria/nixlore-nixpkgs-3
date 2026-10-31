From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ssh-client-config: 2026.8.20 -> 2026.12.24
Date: Sat, 31 Oct 2026 06:01:44 +0000
Message-ID: <560158.c6539850329@nixpkgs.nixlore.dev>
In-Reply-To: <560158@nixpkgs.nixlore.dev>
References: <560158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560158#issuecomment-6539850329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031060144.n3Bq6X9QzHncWQltDcOYHkrkGnaIJIeXdN2cEoYtoSA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560158`
Commit: [`f4e4174d0d5a5c36918e517c9836c760a28847f8`](https://github.com/NixOS/nixpkgs/commit/f4e4174d0d5a5c36918e517c9836c760a28847f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4e4174d0d5a5c36918e517c9836c760a28847f8..pull/560158/head))
Merge: [`7b4bb57da0a15adfcc454d94519be5ccfca3d42a`](https://github.com/NixOS/nixpkgs/commit/7b4bb57da0a15adfcc454d94519be5ccfca3d42a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41174086713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvy2r27qrpssk0njyi6z633wp88viz9r-python3.14-tree-sitter-ssh-client-config-2026.10.29-dist \
  /nix/store/q4knzdqc2p0lvax443mal4ghbv75hcn7-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/pc5dd8p1hgg5k00dizp98mb5z7jdfifq-diffsitter-0.8.4 \
  /nix/store/6x82pgmsnadx9h8v1qhzvnrm19vf4p9z-steelix-0-unstable-2026-10-18 \
  /nix/store/yc0y3mp2k3dn4kn4h0nwpqzn8w9qr7qp-python3.14-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/qvdjm4qwxbryshf7vfmz4dfqxy1kgw50-python3.13-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/ficsg3day8bmqdv3isikhbp0ixggbn18-python3.13-tree-sitter-ssh-client-config-2026.10.29-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pjx6drcb1iwykx6y1b61rmcxshsxv5d-python3.14-tree-sitter-ssh-client-config-2026.10.29-dist \
  /nix/store/i7y5pqna3hj1a1w30g2wq5l2vch23ikl-python3.13-tree-sitter-ssh-client-config-2026.10.29-dist \
  /nix/store/scpyy89g5nrn6z9g161xxzyz5f47gin0-python3.14-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/pcaz3brv03rzgrddl6vqpkxibzw8vwkx-steelix-0-unstable-2026-10-18 \
  /nix/store/kmd0123xqc5w4rvj3r18axnbpgg4xccb-python3.13-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/44y6454qi48br7xn0v483cs9glixrisl-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/wn9gl9zrdw4iid7x2lp33dy0kndsawp9-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vpr8hg1bd43b7xj0v2jkkbh6kdcn87il-steelix-0-unstable-2026-10-18 \
  /nix/store/4dv3x37lf202d7qw580r9m8gl53mqpp5-diffsitter-0.8.4 \
  /nix/store/4rg12m6r4xik1r626j9n6b4dq3ya1mfi-python3.13-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/65w2f12xn5jy4xy7jcmlkfmr5xzqxg86-python3.13-tree-sitter-ssh-client-config-2026.10.29-dist \
  /nix/store/6ksgchcr52n94ahmsdbbmd1wh760394m-python3.14-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/2gzm4vc9h80pfg9df1ixsay98vsbbvpw-tree-sitter-ssh-client-config-2026.10.29 \
  /nix/store/f4gy2a5hkgb59zsapg8vrh9dif2z0lh6-python3.14-tree-sitter-ssh-client-config-2026.10.29-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- tree-sitter-grammars.tree-sitter-ssh-client-config
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- steelix
- tree-sitter-grammars.tree-sitter-ssh-client-config
