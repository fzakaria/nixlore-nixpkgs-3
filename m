From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] idea.*: remove old versions
Date: Tue, 28 Feb 2017 21:52:07 +0000
Message-ID: <23297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23297
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Remove old version of JetBrains IDEs, no longer updated by JetBrains (and at least 3 majors versions has been released since this versions).

I splited #23081 to avoid confusion between version bump and clean-up.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23297
base-commit: 61785c55319dbb1d3af1f2d362d028f6814570af
