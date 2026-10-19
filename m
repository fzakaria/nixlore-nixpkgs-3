From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-metricsdrilldown-app: 2.5.1 -> 3.3.0
Date: Mon, 19 Oct 2026 09:43:56 +0000
Message-ID: <575838.c6264323540@nixpkgs.nixlore.dev>
In-Reply-To: <575838@nixpkgs.nixlore.dev>
References: <575838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575838#issuecomment-6264323540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019094356.8zSXOWarfir5nJVZeLprHyJfj7TQEVJyzbzWgiyB294@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575838`
Commit: [`7f7bff15055d645df5f68d7f570f732190529701`](https://github.com/NixOS/nixpkgs/commit/7f7bff15055d645df5f68d7f570f732190529701) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f7bff15055d645df5f68d7f570f732190529701..pull/575838/head))
Merge: [`48e9042af70fa36bfa14c84bd262e917dca15a55`](https://github.com/NixOS/nixpkgs/commit/48e9042af70fa36bfa14c84bd262e917dca15a55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39231717566/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5g4g9k4pahk1q9bwmr8zi2wcg0srzdpi-grafana-metricsdrilldown-app-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3by4x6mdszyppw5sa5b5qx61sdl4crf-grafana-metricsdrilldown-app-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w6ykgs9yfq4cn1akzm7a2hcrs5y5ihlh-grafana-metricsdrilldown-app-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-metricsdrilldown-app

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-metricsdrilldown-app

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-metricsdrilldown-app
