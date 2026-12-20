From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: 0-unstable-2025-11-12 -> 0-unstable-2026-10-14
Date: Sun, 20 Dec 2026 21:19:52 +0000
Message-ID: <605179.c7894766068@nixpkgs.nixlore.dev>
In-Reply-To: <605179@nixpkgs.nixlore.dev>
References: <605179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605179#issuecomment-7894766068
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 605179`
Commit: [`75bea6c30d86553643c70a201ad31ff03566d35b`](https://github.com/NixOS/nixpkgs/commit/75bea6c30d86553643c70a201ad31ff03566d35b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75bea6c30d86553643c70a201ad31ff03566d35b..pull/605179/head))
Merge: [`5008feae9fb7378cd70d2ab36d544cdb99753274`](https://github.com/NixOS/nixpkgs/commit/5008feae9fb7378cd70d2ab36d544cdb99753274)

Triggered by @Merded (41290484)
Logs: https://github.com/Merded/nixpkgs-review-gha/actions/runs/50680760620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/b104apbslawxi77yr1sdnwhhvlikdmz5-jextract-0-unstable-2026-10-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/yayph0wzd8q4kag6vyxlm40kpnzczz9b-jextract-0-unstable-2026-10-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/zkkgzwrnmy8plv6ycygm2rs0dwfy851q-jextract-0-unstable-2026-10-14
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jextract

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jextract

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jextract
