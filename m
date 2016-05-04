From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 45.0.2 -> 46.0.1
Date: Wed, 04 May 2016 05:55:27 +0000
Message-ID: <15208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15208
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

46.0.1:
- Bug fixes

https://www.mozilla.org/en-US/firefox/46.0.1/releasenotes/

46.0:
- Improved security of the JavaScript Just In Time (JIT) Compiler
- Use Content Decryption Module as a fallback to decode unencrypted H.264 and AAC media where available
- GTK3 integration (GNU/Linux only)
- WebRTC fixes to improve performance and stability

https://www.mozilla.org/en-US/firefox/46.0/releasenotes/

Now using SHA512 provided by Mozilla.
Firefox 46 depends on GTK+3. See #15008 for details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15208
base-commit: eecd06409f2c6cb93d54e63d26ee352b93719a7a
