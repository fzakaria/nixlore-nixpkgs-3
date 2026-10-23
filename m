From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prow: 0-unstable-2026-08-08 -> 0-unstable-2026-12-23
Date: Fri, 23 Oct 2026 10:30:57 +0000
Message-ID: <553526.c6362879434@nixpkgs.nixlore.dev>
In-Reply-To: <553526@nixpkgs.nixlore.dev>
References: <553526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553526#issuecomment-6362879434
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023103057.M-73K5lhmDW1goRN997Kkp7aK45Ywpd1hhU8ADKR5C4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553526`
Commit: [`14f9d632363209e1d448f91409d2c720e8e145da`](https://github.com/NixOS/nixpkgs/commit/14f9d632363209e1d448f91409d2c720e8e145da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14f9d632363209e1d448f91409d2c720e8e145da..pull/553526/head))
Merge: [`5a848c4360b70f0033a5009e87d83566aa9ec8bf`](https://github.com/NixOS/nixpkgs/commit/5a848c4360b70f0033a5009e87d83566aa9ec8bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39937423463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dd5z90cm97mhzb08fky35hgahzlhdis4-prow-0-unstable-2026-10-16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ir46m71kzqdd24gv7hvy259yq1rhvhhl-prow-0-unstable-2026-10-16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flg1chvi0xr84wfjgw9l71w9c45q4wh9-prow-0-unstable-2026-10-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prow

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prow
