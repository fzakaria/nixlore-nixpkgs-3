From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-awk: init at 0-unstable-2026-12-28
Date: Wed, 21 Oct 2026 05:47:21 +0000
Message-ID: <575781.c6309045869@nixpkgs.nixlore.dev>
In-Reply-To: <575781@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781#issuecomment-6309045869
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021054721.UJ9K2S60Jw3h37CFcKqfQKNOEOx4P2FiTSbFatWaW7I@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 575781`
Commit: [`a1d7dcb03c5cfb3883725a478496a459d25b1de9`](https://github.com/NixOS/nixpkgs/commit/a1d7dcb03c5cfb3883725a478496a459d25b1de9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1d7dcb03c5cfb3883725a478496a459d25b1de9..pull/575781/head))
Merge: [`9b6f5cf8158bdac5e65757d79ed3dc8431771f6f`](https://github.com/NixOS/nixpkgs/commit/9b6f5cf8158bdac5e65757d79ed3dc8431771f6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39550887890/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nc2f4bnnqrj5a4h4z8hrh8br82ik4x8-uutils-awk-0-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ziwbmgf0yx1775daj64jj59s2f2xzz8-uutils-awk-0-unstable-2026-10-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7l2g1r45lzcy2sz0pw2ry0v2bpv9sz93-uutils-awk-0-unstable-2026-10-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-awk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-awk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uutils-awk
