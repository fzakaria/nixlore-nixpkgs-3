From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: 4.1.6 -> 4.1.8
Date: Thu, 22 Oct 2026 16:35:03 +0000
Message-ID: <563679.c6345953328@nixpkgs.nixlore.dev>
In-Reply-To: <563679@nixpkgs.nixlore.dev>
References: <563679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563679#issuecomment-6345953328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022163503.mTGgw8d4mrCFDz1Xkgr05RRa3KhjjrjTbMr6v4jpi2o@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563679`
Commit: [`fae10dbff3395ddd1714cf86fb259a37db48e5b3`](https://github.com/NixOS/nixpkgs/commit/fae10dbff3395ddd1714cf86fb259a37db48e5b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fae10dbff3395ddd1714cf86fb259a37db48e5b3..pull/563679/head))
Merge: [`13cf3f47e97b4a2792866e822ee7f67704240ef3`](https://github.com/NixOS/nixpkgs/commit/13cf3f47e97b4a2792866e822ee7f67704240ef3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39812549758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4zl63xij3gj7if96ppb0xbfm94v7lfn5-argo-workflows-4.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg6dkg6c1f2akg9whzbqk2vdh1k5miq8-argo-workflows-4.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- argo-workflows

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- argo-workflows

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- argo-workflows
