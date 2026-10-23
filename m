From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.30.11 -> 2.31.7
Date: Fri, 23 Oct 2026 05:37:12 +0000
Message-ID: <556926.c6358236921@nixpkgs.nixlore.dev>
In-Reply-To: <556926@nixpkgs.nixlore.dev>
References: <556926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556926#issuecomment-6358236921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023053712.8RDSCwxMZ93fytjbFauyPk3t7wGuRBR7d680MiAfL1Q@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556926`
Commit: [`4e6a5c0112ce96bedb8cdf28d3981fb5b8ef68f8`](https://github.com/NixOS/nixpkgs/commit/4e6a5c0112ce96bedb8cdf28d3981fb5b8ef68f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e6a5c0112ce96bedb8cdf28d3981fb5b8ef68f8..pull/556926/head))
Merge: [`c8d3fe362da85c7bcb1bbcf84142f49b02c17eed`](https://github.com/NixOS/nixpkgs/commit/c8d3fe362da85c7bcb1bbcf84142f49b02c17eed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39906406176/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4mggjrp8gdp91r07fnwqsy7ya0yhms0v-ibus-typing-booster-2.31.2 \
  /nix/store/37s4x881l8igpq93y3sb4jp6jz4dlb87-ibus-typing-booster-2.31.2-with-hunspell
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibzlibmahv548ccnkighw5ad512ila6s-ibus-typing-booster-2.31.2-with-hunspell \
  /nix/store/442r6343d7bhr3cz0ya0qjc3032xslq7-ibus-typing-booster-2.31.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ibus-engines.typing-booster-unwrapped
- ibus-engines.typing-booster

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ibus-engines.typing-booster-unwrapped
- ibus-engines.typing-booster

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
