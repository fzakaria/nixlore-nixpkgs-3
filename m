From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmdoc: 0.30.7 -> 1.3.0
Date: Fri, 23 Oct 2026 01:18:49 +0000
Message-ID: <560389.c6355058914@nixpkgs.nixlore.dev>
In-Reply-To: <560389@nixpkgs.nixlore.dev>
References: <560389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560389#issuecomment-6355058914
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023011849._V8b_VTsRTGxPeqemQbTpvlCb--o6D_FkB7mKGE13Yo@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560389`
Commit: [`749d6df23d92468d0cdd68d0577bb4e1ac446358`](https://github.com/NixOS/nixpkgs/commit/749d6df23d92468d0cdd68d0577bb4e1ac446358) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/749d6df23d92468d0cdd68d0577bb4e1ac446358..pull/560389/head))
Merge: [`f7ecfe7a34933320e69006f283a365012723cf3d`](https://github.com/NixOS/nixpkgs/commit/f7ecfe7a34933320e69006f283a365012723cf3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882847729/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmq0f5yydcgi7rjpijxnda6zgiah9kcb-mmdoc-0.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shiiv7r1zwzfd1yp3wsmzjbmg23z08sr-mmdoc-0.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/467wlib065zd2ga84ghs75kpmzb0rpw0-mmdoc-0.27.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mmdoc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mmdoc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mmdoc
