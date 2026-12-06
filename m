From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.55 -> 4.58
Date: Sun, 06 Dec 2026 01:18:56 +0000
Message-ID: <598032.c7449078139@nixpkgs.nixlore.dev>
In-Reply-To: <598032@nixpkgs.nixlore.dev>
References: <598032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598032#issuecomment-7449078139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206011856.FzaBhhcjXfDzMF-bluQ1PNezXKroMoans40LA2b36WE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598032`
Commit: [`e4af611a3df72f0dc1b62432277e1c8306aec845`](https://github.com/NixOS/nixpkgs/commit/e4af611a3df72f0dc1b62432277e1c8306aec845) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4af611a3df72f0dc1b62432277e1c8306aec845..pull/598032/head))
Merge: [`93430bf34ba558ed1eeb6c8b11de9a65657a00b8`](https://github.com/NixOS/nixpkgs/commit/93430bf34ba558ed1eeb6c8b11de9a65657a00b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47572607846/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71hlaxl191rqnyn9m3pb1xhf45b91cql-seaweedfs-4.56
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- seaweedfs-vector
- seaweedfs-volume
- seaweedfs-worker

  :white_check_mark: 1 package built:

- seaweedfs
