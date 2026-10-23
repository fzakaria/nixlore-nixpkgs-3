From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightwalletd: 0.4.19 -> 0.7.0
Date: Fri, 23 Oct 2026 17:11:35 +0000
Message-ID: <546050.c6370486792@nixpkgs.nixlore.dev>
In-Reply-To: <546050@nixpkgs.nixlore.dev>
References: <546050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546050#issuecomment-6370486792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023171135.5VyK5csgtcWXl8Ca6JQ0vETXnjdmdXI0ENz5As0Q1Do@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546050`
Commit: [`d23a0be1a3872948f1d04bc8b4a8295868c51382`](https://github.com/NixOS/nixpkgs/commit/d23a0be1a3872948f1d04bc8b4a8295868c51382) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d23a0be1a3872948f1d04bc8b4a8295868c51382..pull/546050/head))
Merge: [`7fb9ebfaebbc62b01a4f79f9d28c1f8f39854353`](https://github.com/NixOS/nixpkgs/commit/7fb9ebfaebbc62b01a4f79f9d28c1f8f39854353)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39992185500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1c4zv1bcf49x1j1lb5hxhwwygh852hg-lightwalletd-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i2hrz3s6l00in6035s24m9rzb17w368a-lightwalletd-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lightwalletd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lightwalletd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lightwalletd
