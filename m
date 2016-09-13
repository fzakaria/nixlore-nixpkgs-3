From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flashplayer: 11.2.202.632 -> 11.2.202.635
Date: Tue, 13 Sep 2016 13:47:48 +0000
Message-ID: <18562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18562
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~Critical security fix. Backporting is needed.~~

https://helpx.adobe.com/flash-player/release-note/release-notes-flash-player-11_20120305.html
http://www.adobe.com/support/security/bulletins/apsb12-09.html
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2012-0779

[edit] those security fixes are for 11.2.202.**2**35, not for 635 [/edit]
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18562
base-commit: 49ba0b7896a4e8f70c2c8e9571c814e5dd1d3931
