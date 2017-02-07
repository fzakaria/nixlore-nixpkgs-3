From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nghttp2: 1.17.0 -> 1.19.0
Date: Tue, 07 Feb 2017 20:20:31 +0000
Message-ID: <22534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22534
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package update.
New features as documented in changelogs : https://github.com/nghttp2/nghttp2/releases

###### Motivation for this change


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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Builds and runs successfully on NixOS-16.09 :
- with OpenSSL 1.0.2k
- with OpenSSL 1.1.0d
- running kernel 4.4.47 or running kernel 4.8.17-grsec

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22534
base-commit: a750890b0e885ff6f638c064fb7b19069b919b64
