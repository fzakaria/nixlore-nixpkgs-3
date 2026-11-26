From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ping-exporter: 1.3.1 -> 1.3.3
Date: Thu, 26 Nov 2026 04:59:23 +0000
Message-ID: <592701.c7183079139@nixpkgs.nixlore.dev>
In-Reply-To: <592701@nixpkgs.nixlore.dev>
References: <592701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592701#issuecomment-7183079139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126045923.gVr-Aq9AGAIgr7Kk2RXHPFPYgXwKW-BW9zEpTRITtkA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592701`
Commit: [`430d353e39c8dff75f2c34f53d45fe08f4921ff1`](https://github.com/NixOS/nixpkgs/commit/430d353e39c8dff75f2c34f53d45fe08f4921ff1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/430d353e39c8dff75f2c34f53d45fe08f4921ff1..pull/592701/head))
Merge: [`43678a9c8d16cb534cbb378b00c6cd993d87c319`](https://github.com/NixOS/nixpkgs/commit/43678a9c8d16cb534cbb378b00c6cd993d87c319)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45757079852/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6qm80ikj8glrx6nrf3xq6n9v0h7jhmp7-ping-exporter-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qgbg325fqx6206i2abi2wv4blyfgncs-ping-exporter-1.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dz6g46p01c61cxqaxqj0amzqqh4va1j5-ping-exporter-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-ping-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-ping-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-ping-exporter
