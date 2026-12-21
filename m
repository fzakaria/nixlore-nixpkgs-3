From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix Darwin build
Date: Mon, 21 Dec 2026 10:00:24 +0000
Message-ID: <605408.c7908417602@nixpkgs.nixlore.dev>
In-Reply-To: <605408@nixpkgs.nixlore.dev>
References: <605408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605408#issuecomment-7908417602
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 605408`
Commit: [`bbd77737b1d09126c26199b8bea71c411b37e17d`](https://github.com/NixOS/nixpkgs/commit/bbd77737b1d09126c26199b8bea71c411b37e17d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbd77737b1d09126c26199b8bea71c411b37e17d..pull/605408/head))
Merge: [`270599a4fdd19efad1cc826881e9ac472348577f`](https://github.com/NixOS/nixpkgs/commit/270599a4fdd19efad1cc826881e9ac472348577f)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50773767405/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/fvdwimhacykiwhn0qddj4l5a5bll50va-element-desktop-1.12.38
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- element-desktop
