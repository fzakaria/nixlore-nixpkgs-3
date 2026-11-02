From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-metricsdrilldown-app: 2.5.1 -> 3.3.0
Date: Mon, 02 Nov 2026 09:54:34 +0000
Message-ID: <575838.c6574167382@nixpkgs.nixlore.dev>
In-Reply-To: <575838@nixpkgs.nixlore.dev>
References: <575838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575838#issuecomment-6574167382
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102095434.IsbgsScgEyU0EBRuPPlB8jfqIG6oLdKHMXvr-7eSXxA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575838`
Commit: [`e30cfccebddbe99db14908664f3faa46b17ca227`](https://github.com/NixOS/nixpkgs/commit/e30cfccebddbe99db14908664f3faa46b17ca227) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e30cfccebddbe99db14908664f3faa46b17ca227..pull/575838/head))
Merge: [`0f8867fc5653107167848011fd4dcd011f47a89c`](https://github.com/NixOS/nixpkgs/commit/0f8867fc5653107167848011fd4dcd011f47a89c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423674670/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3znv4aq2s9vncahhksnynyjl7d2ql5z6-grafana-metricsdrilldown-app-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc6347hl0s9c9jfhy4d67rk7xmnfvggc-grafana-metricsdrilldown-app-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ifjf4nmry7jzsg8km6lav4wy7ksava8-grafana-metricsdrilldown-app-3.1.0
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
