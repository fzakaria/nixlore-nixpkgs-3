From: "spamntaters" <spamntaters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Opera: 44.0.2510.857 -> 45.0.2552.812
Date: Sat, 20 May 2017 00:12:31 +0000
Message-ID: <25933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25933
X-GitHub-Login: spamntaters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- User interface updates. Telegram, Whatsapp, Facebook Messenger are able to be pinned in a side panel.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS (Nixos channel: nixos-unstable Commit: 0afb6d789c)
   - [ ] macOS
   - [ ] Linux 
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25933
base-commit: 9f6b1dca58375de995e8af4ae44ae76e3dd5f0f7
