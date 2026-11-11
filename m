From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: 6.17.19+260832 -> 7.15.1+261217
Date: Wed, 11 Nov 2026 12:18:41 +0000
Message-ID: <585992.c6795599511@nixpkgs.nixlore.dev>
In-Reply-To: <585992@nixpkgs.nixlore.dev>
References: <585992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585992#issuecomment-6795599511
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111121841.W20mkQ_jjU_boxttwNlHKpX5Ng-O0T7JDbhcGCSwtcM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585992`
Commit: [`3e8f9696b102c58616f823c49ce95c71cce7db8b`](https://github.com/NixOS/nixpkgs/commit/3e8f9696b102c58616f823c49ce95c71cce7db8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e8f9696b102c58616f823c49ce95c71cce7db8b..pull/585992/head))
Merge: [`f283d622048523801a6c1ba92f21998efd4ac733`](https://github.com/NixOS/nixpkgs/commit/f283d622048523801a6c1ba92f21998efd4ac733)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43018160448/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjkscq4d6z49yr08v7jz8y2352h39kxx-limesurvey-7.9.1+261102
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mjdflfzaa999409rapndvdaax9jc993q-limesurvey-7.9.1+261102
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsmr506p1fh0zkijhxn6yycm8qx5pfr0-limesurvey-7.9.1+261102
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- limesurvey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- limesurvey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- limesurvey
