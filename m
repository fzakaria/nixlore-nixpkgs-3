From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercure: 0.24.2 -> 1.1.10
Date: Thu, 12 Nov 2026 16:06:36 +0000
Message-ID: <587070.c6828850859@nixpkgs.nixlore.dev>
In-Reply-To: <587070@nixpkgs.nixlore.dev>
References: <587070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587070#issuecomment-6828850859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112160636.sWsvnQbmrW5YCzdlbv-CbNxmOLJMfvYWCzp1ENO5nZc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587070`
Commit: [`7989e843d0f6be0b5e67c89cc16159267b053cd4`](https://github.com/NixOS/nixpkgs/commit/7989e843d0f6be0b5e67c89cc16159267b053cd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7989e843d0f6be0b5e67c89cc16159267b053cd4..pull/587070/head))
Merge: [`cb0dd3466e2510a8c09d6680fba3f88fd316acc0`](https://github.com/NixOS/nixpkgs/commit/cb0dd3466e2510a8c09d6680fba3f88fd316acc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43250959470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c67sqmdrr6hy2k1l1jrcrvc0n1wqxz18-mercure-1.1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dx4pnnriy6xqcjisf9zvlpaxp3q5qfva-mercure-1.1.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xn3kanja8v8b4q0h3mdzfdflsl7c3b3l-mercure-1.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mercure

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mercure

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mercure
