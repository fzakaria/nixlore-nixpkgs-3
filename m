From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kde5: add hack font dependency
Date: Sat, 25 Feb 2017 12:33:32 +0000
Message-ID: <23169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23169
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hack is the recommended monospaced font for KDE.
See #22975

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is my first PR on a service, so I'm still trying to figure how I can test it.
If someone call tell me how to do it, I would be happy to test. I'll continue to search how to do this.

PS: as a new user, something I miss is a good documentation about how to contribute, especially for the testing part. There is a documentation about writing packages but not really about testing them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23169
base-commit: ae1c0add81845807172155ca9c22fe3ed47dfc54
