From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cxx: 1.7.0 -> 2.0.0
Date: Fri, 23 Oct 2026 17:40:41 +0000
Message-ID: <547089.c6371025093@nixpkgs.nixlore.dev>
In-Reply-To: <547089@nixpkgs.nixlore.dev>
References: <547089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547089#issuecomment-6371025093
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023174041.P_lwq7oZp_K7xwetYktTIVlkPnzOuNa282BH9kT0mUg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547089`
Commit: [`89875f46d581e6782ddd1937a1581ca6704ed371`](https://github.com/NixOS/nixpkgs/commit/89875f46d581e6782ddd1937a1581ca6704ed371) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89875f46d581e6782ddd1937a1581ca6704ed371..pull/547089/head))
Merge: [`4269e420e8068b309763ab0868a1752df4e9033f`](https://github.com/NixOS/nixpkgs/commit/4269e420e8068b309763ab0868a1752df4e9033f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39989894294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhclwrv62im6cj8qrw7jd4bkq2kxapij-miktex-25.12 \
  /nix/store/sakanh92cy25yjfs5k6wmzgaag20jyr4-log4cxx-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28qyipdsbsv9cp47gkvn711vbahgnjgb-miktex-25.12 \
  /nix/store/hmn3xy7dxi7h82j5xylgyzsvagnjhv0q-log4cxx-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34j9nl80cn33712svs4gq1adg3lcgjnw-log4cxx-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- log4cxx
- miktex

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- log4cxx
- miktex

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- log4cxx
