From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-bootstrap: 1.4.350 -> 1.4.372
Date: Fri, 23 Oct 2026 10:01:20 +0000
Message-ID: <554128.c6362373972@nixpkgs.nixlore.dev>
In-Reply-To: <554128@nixpkgs.nixlore.dev>
References: <554128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554128#issuecomment-6362373972
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023100120.Twd-B4n1kVlcokn1hM1sEJb9cn6Diq3EDG-UyJ7WIdU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554128`
Commit: [`7e7f3d825752b436d1cde713af2e55e3bbd88f5d`](https://github.com/NixOS/nixpkgs/commit/7e7f3d825752b436d1cde713af2e55e3bbd88f5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e7f3d825752b436d1cde713af2e55e3bbd88f5d..pull/554128/head))
Merge: [`5f40607af6813db495db8116d2369e3d588efb63`](https://github.com/NixOS/nixpkgs/commit/5f40607af6813db495db8116d2369e3d588efb63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39934409893/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7b5vysqns70vv55c9wbi4mip1cqilmi-vk-bootstrap-1.4.363
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1qd78bdf8rpm8gp3p4lybh4kdakn4a6-vk-bootstrap-1.4.363
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mm48xh3fmisplb2dv4pn0lkk61pjnk53-vk-bootstrap-1.4.363
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vk-bootstrap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vk-bootstrap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vk-bootstrap
