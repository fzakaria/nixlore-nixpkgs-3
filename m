From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox-bin: 45.0.2 -> 46.0
Date: Tue, 26 Apr 2016 13:46:35 +0000
Message-ID: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008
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
- Improved security of the JavaScript Just In Time (JIT) Compiler
- Use Content Decryption Module as a fallback to decode unencrypted H.264 and AAC media where available
- GTK3 integration (GNU/Linux only)
- WebRTC fixes to improve performance and stability

https://www.mozilla.org/en-US/firefox/46.0/releasenotes/

I will use SHA512 from the next release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15008
base-commit: 97abaab90cfeb5f719e47992e544e1790cf318c8
