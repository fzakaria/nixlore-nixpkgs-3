From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document changes since the 13.10 release
Date: Wed, 02 Apr 2014 21:22:51 +0000
Message-ID: <2112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2112
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`14.04`'s release is coming up, and there have been a lot of changes since `13.10`. We should ensure we have documentation for all of the major ones.

@vcunat suggests: edit the list in-place (feel free to change formatting; omit bugfix version parts)
- [ ] kernel: 3.4 -> 3.12
- [ ] gcc: 4.6 -> 4.8
- [ ] xorg-server: 1.13 -> 1.14
- [ ] mesa: 9.1 -> 10.1? (now with llvm-3.4)
- [ ] gtk3 stack: 3.8 -> 3.12
- [ ] KDE: 4.10 -> 4.12
- [ ] binutils has gold by default
- [ ] merger of generic and custom kernel builds (including multiple outputs)
- [ ] oracle jdk 7
- [ ] icedtea 7
- [ ] removal of `__overrides` usage
- [ ] kmscon support
- [ ] `baseUnit` support for systemd units
- [ ] Support for the full released llvm toolset
- [ ] New maintainership standards
- [ ] `keys` group and `/run/keys` as ramfs
- [ ] `mutableUsers = false`
- [ ] SSH substituter support in NixOS
- [ ] PHP pecl package support
- [ ] Experimental Gnome 3.10 support for desktop manager
- [ ] All NixOS option renames done in 14.04

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2112
