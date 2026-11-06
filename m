From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-sentry-datasource: 2.2.1 -> 2.2.13
Date: Fri, 06 Nov 2026 10:23:12 +0000
Message-ID: <461125.c6682624246@nixpkgs.nixlore.dev>
In-Reply-To: <461125@nixpkgs.nixlore.dev>
References: <461125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461125#issuecomment-6682624246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106102312.42wfbJvxbR3g8mKZ_Ru09foWv3c0VQ3_4D1I92f7BRs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 461125`
Commit: [`b9fd3e32ced5428d967a91c12f712f974ce3e5c6`](https://github.com/NixOS/nixpkgs/commit/b9fd3e32ced5428d967a91c12f712f974ce3e5c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9fd3e32ced5428d967a91c12f712f974ce3e5c6..pull/461125/head))
Merge: [`9503256f1fcf6452964a2367af3e9130038f25d1`](https://github.com/NixOS/nixpkgs/commit/9503256f1fcf6452964a2367af3e9130038f25d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42193864846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96p18ww4hh364pjrc1xghp0c5dfbqv1h-grafana-sentry-datasource-2.2.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5lfydnq2a6bn1a2db9whalxs91kgjxjk-grafana-sentry-datasource-2.2.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxyc33yzqmnz3f7bvjb9kj2i8p0hc58s-grafana-sentry-datasource-2.2.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-sentry-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-sentry-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-sentry-datasource
