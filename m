From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcey: 3.6.5 -> 3.9.6
Date: Mon, 02 Nov 2026 10:01:23 +0000
Message-ID: <567919.c6574305486@nixpkgs.nixlore.dev>
In-Reply-To: <567919@nixpkgs.nixlore.dev>
References: <567919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567919#issuecomment-6574305486
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102100123.xlkiKsfR-BCSYqhyQkOrBX6okMPTiGWQnPPptI0G8jw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567919`
Commit: [`1da6544d005c7fa1628a2cc6c4c5d33bea69276e`](https://github.com/NixOS/nixpkgs/commit/1da6544d005c7fa1628a2cc6c4c5d33bea69276e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1da6544d005c7fa1628a2cc6c4c5d33bea69276e..pull/567919/head))
Merge: [`59ca7be5cd7a3b0bab93c3404f45de2b6f873b91`](https://github.com/NixOS/nixpkgs/commit/59ca7be5cd7a3b0bab93c3404f45de2b6f873b91)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424271743/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9y3zxbmlgz41i1xw2h4c3bhd4swrjis-sourcey-3.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhrakyrsgzgnjnmpbkd3f01c7s400dbb-sourcey-3.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nvj4vx781cfz3hnfd1fbkk3k3m54wzwv-sourcey-3.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sourcey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sourcey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sourcey
