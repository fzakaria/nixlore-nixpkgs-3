From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 1.4.2 -> 1.5.3
Date: Fri, 23 Oct 2026 03:00:02 +0000
Message-ID: <558962.c6356320962@nixpkgs.nixlore.dev>
In-Reply-To: <558962@nixpkgs.nixlore.dev>
References: <558962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558962#issuecomment-6356320962
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023030002.wtdRttME5v2CDCuLUtkZDPi8Y1a1qeotYREICdVVlt0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558962`
Commit: [`e96de557b1aca48129896b2b064f178faed48cc1`](https://github.com/NixOS/nixpkgs/commit/e96de557b1aca48129896b2b064f178faed48cc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e96de557b1aca48129896b2b064f178faed48cc1..pull/558962/head))
Merge: [`0499bc17694b84084fb65e4ef97f2dc89988d7a0`](https://github.com/NixOS/nixpkgs/commit/0499bc17694b84084fb65e4ef97f2dc89988d7a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39892266031/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43bmfns4bw05zqabyh5gbshl4vdmdrgq-synthv1-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wls3va19fqxmj6lxg99zyg158mxfsqz-synthv1-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synthv1

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synthv1

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
