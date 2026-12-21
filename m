From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 5.9.1 -> 5.9.5, fix Darwin check phase
Date: Mon, 21 Dec 2026 13:18:36 +0000
Message-ID: <605508.c7913332693@nixpkgs.nixlore.dev>
In-Reply-To: <605508@nixpkgs.nixlore.dev>
References: <605508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605508#issuecomment-7913332693
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 605508`
Commit: [`0cbce6f14be51fe94fd7f0368ab37614d72f161c`](https://github.com/NixOS/nixpkgs/commit/0cbce6f14be51fe94fd7f0368ab37614d72f161c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cbce6f14be51fe94fd7f0368ab37614d72f161c..pull/605508/head))
Merge: [`63948cb97c7341e9ba3dc488b11d8992297db32a`](https://github.com/NixOS/nixpkgs/commit/63948cb97c7341e9ba3dc488b11d8992297db32a)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/50804166999/attempts/1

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
