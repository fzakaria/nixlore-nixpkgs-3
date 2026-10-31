From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hcl2: 7.3.1 -> 8.3.0
Date: Sat, 31 Oct 2026 08:03:20 +0000
Message-ID: <507956.c6540927825@nixpkgs.nixlore.dev>
In-Reply-To: <507956@nixpkgs.nixlore.dev>
References: <507956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507956#issuecomment-6540927825
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031080320.JTeWwY9HAlIA2z3XFXmUy4n9J5zOhW-8h8riXX2jshY@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 507956`
Commit: [`9f7dd4282e709e958f05695ef1466aedda96c8af`](https://github.com/NixOS/nixpkgs/commit/9f7dd4282e709e958f05695ef1466aedda96c8af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f7dd4282e709e958f05695ef1466aedda96c8af..pull/507956/head))
Merge: [`5861d0a1d188a1727e7f259434b80d337bce8205`](https://github.com/NixOS/nixpkgs/commit/5861d0a1d188a1727e7f259434b80d337bce8205)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41181778358/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bplrap2rsgb70hrqx87whcf5wwi64ng-terraform_local-0.25.0 \
  /nix/store/3mdd37gimbpw7b9b3dm044m55b8wvv0w-terraform_local-0.25.0-dist \
  /nix/store/0blfgz00acib60j98manwg32s30867av-python3.13-python-hcl2-8.1.4 \
  /nix/store/zb5pbj45n84kqdrvlrdy90hz98xa4ws2-python3.14-python-hcl2-8.1.4 \
  /nix/store/k3cwkgj8idpaxr618c2nnx9l6yl0dkrc-python3.13-python-hcl2-8.1.4-dist \
  /nix/store/8f4z58p36jwb4g3vf0pw9d4afqhvxsk7-python3.14-python-hcl2-8.1.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibc18abbxgnp5i5znlqil129bbl65jzy-python3.14-python-hcl2-8.1.4 \
  /nix/store/g0ds4kxqaq4sc7ky24rsadncf851pc7a-python3.14-python-hcl2-8.1.4-dist \
  /nix/store/x8znyz08hsfdwnq12z0nw683hg9sr3f9-terraform_local-0.25.0-dist \
  /nix/store/512d3di5s45yf645yyhqc132061n5vmm-python3.13-python-hcl2-8.1.4-dist \
  /nix/store/spl1mpz7vmxkirk0nc9kx1j0iljxpq5b-python3.13-python-hcl2-8.1.4 \
  /nix/store/65idmpv1s0nnnw7ldcxzzakidf7nx88j-terraform_local-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnms0q3b594mx7ki6wfrld8q4rczvkrh-python3.14-python-hcl2-8.1.4-dist \
  /nix/store/r3ryk4fyl7x4vp5n2kgs80aw64w0z35b-python3.13-python-hcl2-8.1.4-dist \
  /nix/store/dilqp36x3falaqgx25cpp8yw6ykyp3a6-python3.14-python-hcl2-8.1.4 \
  /nix/store/s9n4xwjrb0qpqwdb6nsgq72zj5fsksqm-python3.13-python-hcl2-8.1.4 \
  /nix/store/f4i347c8zqblmd5dxwpq4vcnps8y3kng-terraform_local-0.25.0-dist \
  /nix/store/pymyp7hfdr1l4d7p66rkmxpkm6jk022y-terraform_local-0.25.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- phase-cli

  :white_check_mark: 3 packages built:

- python314Packages.python-hcl2
- python313Packages.python-hcl2
- terraform-local

---
### `aarch64-linux`

  :x: 1 package failed to build:

- phase-cli

  :white_check_mark: 3 packages built:

- python314Packages.python-hcl2
- terraform-local
- python313Packages.python-hcl2

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- phase-cli

  :white_check_mark: 3 packages built:

- python313Packages.python-hcl2
- python314Packages.python-hcl2
- terraform-local
