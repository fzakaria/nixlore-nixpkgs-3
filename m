From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_manu?= =?utf-8?q?al,_add_some_user_notes_=E2=80=A6?=
Date: Wed, 01 May 2019 22:36:32 +0000
Message-ID: <60682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…that should be there but don't fit in any chapter

###### Motivation for this change

Answering questions about locales on non-NixOS makes me wonder why it is still not in the Nixpkgs manual.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Assured whether relevant documentation is up to date (this is the entirety of the PR)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60682
base-commit: 4dd5c93998da55002fdec1c715c680531420381c
