From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karate: 2.1.1 -> 2.1.5
Date: Fri, 23 Oct 2026 12:00:52 +0000
Message-ID: <552573.c6364382519@nixpkgs.nixlore.dev>
In-Reply-To: <552573@nixpkgs.nixlore.dev>
References: <552573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552573#issuecomment-6364382519
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023120052.mm_8j1zV3fRtcomWp0MfK6Ob7YTFxamUHnNpLs3M6-U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552573`
Commit: [`073a346eb0aa70c7dd9e8f191711add7e817e6e9`](https://github.com/NixOS/nixpkgs/commit/073a346eb0aa70c7dd9e8f191711add7e817e6e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/073a346eb0aa70c7dd9e8f191711add7e817e6e9..pull/552573/head))
Merge: [`a4593b8e7b8af5785e671d9d09a90c3ca9ab7457`](https://github.com/NixOS/nixpkgs/commit/a4593b8e7b8af5785e671d9d09a90c3ca9ab7457)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39948013901/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8g81s89pqp74qwvh49h2zl5f332n2rp-karate-2.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msq0fpkb5ich0ccadk630y1sng2ywss0-karate-2.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9c20a5mahskcabyrf6ggqr1ai8yv7kj-karate-2.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- karate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- karate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- karate
