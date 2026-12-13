From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] svelte-language-server: 0.18.8 -> 0.19.3
Date: Sun, 13 Dec 2026 12:00:23 +0000
Message-ID: <601814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601814
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213120023.8Ru7os8dzh1-5r5G5JXTC_8JkSGYmMG8HbSHUaTvnAk@z>

Changelog: 
https://github.com/sveltejs/language-tools/releases/tag/svelte-language-server%400.19.0
https://github.com/sveltejs/language-tools/releases/tag/svelte-language-server%400.19.1
https://github.com/sveltejs/language-tools/releases/tag/svelte-language-server%400.19.2
https://github.com/sveltejs/language-tools/releases/tag/svelte-language-server%400.19.3

The package builds successfully, but svelteserver fails at startup with: Cannot find module 'svelte/compiler'.

Tested on aarch64-darwin with both Svelte 4 and 5 projects.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601814
base-commit: 5d6c695483c18e08f8a3c5dff71e7f4a7e21f780
