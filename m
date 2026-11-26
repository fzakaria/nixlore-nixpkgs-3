From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdk8s-cli: 2.207.81 -> 2.207.104
Date: Thu, 26 Nov 2026 03:40:17 +0000
Message-ID: <592876.c7181922145@nixpkgs.nixlore.dev>
In-Reply-To: <592876@nixpkgs.nixlore.dev>
References: <592876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592876#issuecomment-7181922145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126034017.9Ol04XmNdynQneo7LZ1_i0DPq3ApiSeAH4xUJQIzsZc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592876`
Commit: [`c20f019415963c33b1d020d2d0a25b0c3a84f596`](https://github.com/NixOS/nixpkgs/commit/c20f019415963c33b1d020d2d0a25b0c3a84f596) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c20f019415963c33b1d020d2d0a25b0c3a84f596..pull/592876/head))
Merge: [`692999c339e7a18add17a86b89f26ac4f393d298`](https://github.com/NixOS/nixpkgs/commit/692999c339e7a18add17a86b89f26ac4f393d298)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45748908750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gv6csv14ak5r6gwdbfnyzlagp3v7il7-cdk8s-cli-2.207.87
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fynjz5b0ijvxp2bwwaarza56w9rv24wr-cdk8s-cli-2.207.87
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5969nmjqgxb5fzf1bd4cl9svjx3hvg3-cdk8s-cli-2.207.87
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdk8s-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdk8s-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdk8s-cli
