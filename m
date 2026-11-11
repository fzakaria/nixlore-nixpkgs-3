From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-clickhouse-datasource: 4.23.3 -> 4.26.0
Date: Wed, 11 Nov 2026 14:52:19 +0000
Message-ID: <584327.c6799068473@nixpkgs.nixlore.dev>
In-Reply-To: <584327@nixpkgs.nixlore.dev>
References: <584327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584327#issuecomment-6799068473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111145219.QhWpU5PHB_jvTSC0rcq4hV6aoZ7z5tR9k5lEZfeic50@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584327`
Commit: [`e871a9f24847df2be49dc191c55456d27a6ce387`](https://github.com/NixOS/nixpkgs/commit/e871a9f24847df2be49dc191c55456d27a6ce387) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e871a9f24847df2be49dc191c55456d27a6ce387..pull/584327/head))
Merge: [`5ad1bc453ed7b0d7fe0531bb90c2a76352c01bca`](https://github.com/NixOS/nixpkgs/commit/5ad1bc453ed7b0d7fe0531bb90c2a76352c01bca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43041743648/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kv9h2qrq4x9a092d2xg0p8cpsjn3qdp0-grafana-clickhouse-datasource-4.23.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sbai2ravp4192jhd5fyj5ixj4520lqp-grafana-clickhouse-datasource-4.23.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3173ys4f9bz8bnsypn2v5fvj8izjxl3b-grafana-clickhouse-datasource-4.23.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-clickhouse-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-clickhouse-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-clickhouse-datasource
