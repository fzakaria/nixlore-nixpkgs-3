From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onefetch: 3.2.0 -> 3.5.0
Date: Sun, 22 Nov 2026 09:20:44 +0000
Message-ID: <591546.c7077089290@nixpkgs.nixlore.dev>
In-Reply-To: <591546@nixpkgs.nixlore.dev>
References: <591546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591546#issuecomment-7077089290
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122092044.SjVRVGOC0fr03kRJENJjkpKD0P9dvsogtA5KNiq7OoY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591546`
Commit: [`ec9e7b5a8a2c5dd586ff728a6612708e085b0876`](https://github.com/NixOS/nixpkgs/commit/ec9e7b5a8a2c5dd586ff728a6612708e085b0876) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec9e7b5a8a2c5dd586ff728a6612708e085b0876..pull/591546/head))
Merge: [`b10e7b17b12a1a0b4b7f26ef1f46e46bb423ed66`](https://github.com/NixOS/nixpkgs/commit/b10e7b17b12a1a0b4b7f26ef1f46e46bb423ed66)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45006099665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2kqih26bwmkrxnq23241a0qmsz3mrw9-onefetch-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgm31giahj7m1j4b0cd0mp6s3bhyisay-onefetch-3.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvkfswqr6jl7qfdrkcppzkc7v8ajghd5-onefetch-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- onefetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- onefetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- onefetch
