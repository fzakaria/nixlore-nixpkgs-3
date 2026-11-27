From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2026-10-14 -> 2026-12-14
Date: Fri, 27 Nov 2026 23:20:44 +0000
Message-ID: <594076.c7230067992@nixpkgs.nixlore.dev>
In-Reply-To: <594076@nixpkgs.nixlore.dev>
References: <594076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594076#issuecomment-7230067992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127232044.FJ_PF7uxncZW1zu-FftpU4tM2N4CQxW3rL9qd2xT9KI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594076`
Commit: [`88bfc2bd274ef6b2e84675d4ff5c69bb9807623c`](https://github.com/NixOS/nixpkgs/commit/88bfc2bd274ef6b2e84675d4ff5c69bb9807623c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88bfc2bd274ef6b2e84675d4ff5c69bb9807623c..pull/594076/head))
Merge: [`d1515e72b61e0698669c325a72a2dc45bacf36e8`](https://github.com/NixOS/nixpkgs/commit/d1515e72b61e0698669c325a72a2dc45bacf36e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46081245474/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzarypndsa13ddv5cm0k51iyi51p3d6z-erlang-language-platform-2026-11-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/islbwgwv3vbmzix467l5v905npp20i0l-erlang-language-platform-2026-11-20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56m3r2d7ycqdirls2hg2i7nfzg1inppr-erlang-language-platform-2026-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- erlang-language-platform

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- erlang-language-platform

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- erlang-language-platform
