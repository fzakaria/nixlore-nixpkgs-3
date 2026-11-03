From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymediamanager: 5.3.4 -> 5.3.6
Date: Tue, 03 Nov 2026 05:31:46 +0000
Message-ID: <581277.c6596267377@nixpkgs.nixlore.dev>
In-Reply-To: <581277@nixpkgs.nixlore.dev>
References: <581277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581277#issuecomment-6596267377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103053146.L48CqGaiP3CdffJgpjOl_WWfAdP3VdSVlGx6brKboPY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581277`
Commit: [`fe05498d8e89ebd21bf6c8b8238f918baf883d23`](https://github.com/NixOS/nixpkgs/commit/fe05498d8e89ebd21bf6c8b8238f918baf883d23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe05498d8e89ebd21bf6c8b8238f918baf883d23..pull/581277/head))
Merge: [`24c1230aca6402ea02d98a112c75fd26d9aae5f1`](https://github.com/NixOS/nixpkgs/commit/24c1230aca6402ea02d98a112c75fd26d9aae5f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583933423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/laz9n1hbcvhp5rdw0lgfb9jswcpv5fw5-tinyMediaManager-5.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l82cmp2ywyldvxsc7kk49wlnhksrsn9k-tinyMediaManager-5.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinymediamanager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinymediamanager
