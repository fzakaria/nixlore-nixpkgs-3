From: "barrucadu" <barrucadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Expose the vsftpd no_anon_password flag.
Date: Sun, 19 Mar 2017 02:00:42 +0000
Message-ID: <24040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24040
X-GitHub-Login: barrucadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This flag is useful for having world-readable anonymous FTP servers. I have my own patched vsftpd.nix file, but as it's such a tiny change I felt it should be pushed into nixpkgs.

###### Things done

- [x] Tested using sandboxing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24040
base-commit: f4f29bcd8b12308f6348dcb8cd452228d55a78b4
