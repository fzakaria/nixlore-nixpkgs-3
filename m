From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 5.9.1 -> 5.9.5
Date: Mon, 21 Dec 2026 10:45:42 +0000
Message-ID: <605396.c7909513363@nixpkgs.nixlore.dev>
In-Reply-To: <605396@nixpkgs.nixlore.dev>
References: <605396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605396#issuecomment-7909513363
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 605396`
Commit: [`91ecc0f7e550a54fd2b8508de69a7d2ab0c79613`](https://github.com/NixOS/nixpkgs/commit/91ecc0f7e550a54fd2b8508de69a7d2ab0c79613) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91ecc0f7e550a54fd2b8508de69a7d2ab0c79613..pull/605396/head))
Merge: [`9094b4b89e029aaa9743381710113bfef996a842`](https://github.com/NixOS/nixpkgs/commit/9094b4b89e029aaa9743381710113bfef996a842)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/50778026423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/xis6z4n5l2rx75lfmzxj6igvdyqyfqry-geph5-5.9.5 \
  /nix/store/8zpdyx28nwi76c63l76m5x2f7321hsxi-gephgui-wry-5.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/b5q4xg94plcv16r4rmh13nf4wpghbwmk-geph5-5.9.5 \
  /nix/store/2jzdjlzn40jdz0chmb9zplby7xvkdkrw-gephgui-wry-5.9.4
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

  :x: 1 package failed to build:

- geph
