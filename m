From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 5.9.1 -> 5.9.5, fix Darwin check phase
Date: Wed, 23 Dec 2026 07:17:21 +0000
Message-ID: <605508.c7983558338@nixpkgs.nixlore.dev>
In-Reply-To: <605508@nixpkgs.nixlore.dev>
References: <605508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605508#issuecomment-7983558338
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605508`
Commit: [`cd1a5036217272a6c629677cb686757d21442c04`](https://github.com/NixOS/nixpkgs/commit/cd1a5036217272a6c629677cb686757d21442c04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd1a5036217272a6c629677cb686757d21442c04..pull/605508/head))
Merge: [`3b919ad49e92d832c96a665bb360326410be2392`](https://github.com/NixOS/nixpkgs/commit/3b919ad49e92d832c96a665bb360326410be2392)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/51268526872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/2kw23a6wf363s56jzz9yngnzaxbr8xsj-geph5-5.9.5 \
  /nix/store/b9xinlpz35lq8fnw9hzh9r1wqr7m4q7f-gephgui-wry-5.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/hzdvlwqgrdppxi4ddvbkka0rv3ij668p-geph5-5.9.5 \
  /nix/store/gvl0yfyw3ahflhiq6xhqafnkgdw4l7pi-gephgui-wry-5.9.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/bv8cy4y0c21b5gcfv677pwkh6pb5fj0p-geph5-5.9.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- geph
- gephgui-wry

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- geph
- gephgui-wry

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- geph
