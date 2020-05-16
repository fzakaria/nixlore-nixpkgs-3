From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] OldSindhi / MarathiCursive Fonts update
Date: Sat, 16 May 2020 03:42:16 +0000
Message-ID: <87925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87925
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fallout from #86417 / #87837. The newer versions of the fonts use tar.xz and so don't need any special handling.

Or they could just be dropped. The original motivation for packaging these was Unicode coverage but Noto has added similar fonts that work fine.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested fonts show up in https://en.wiktionary.org/wiki/Appendix:Unicode/Modi and https://en.wikipedia.org/wiki/Khudawadi_(Unicode_block) correctly
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87925
base-commit: ccd6c7ac6d8285b6136b49e08846d276c9a3148f
