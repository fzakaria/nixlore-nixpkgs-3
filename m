From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-lint: don't find license with new syntax
Date: Sun, 20 Sep 2015 19:34:37 +0000
Message-ID: <9966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9966
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for example this has a correct license:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/ioping/default.nix#L17

but nixpkgs-lint don't recognize it:

```
$ nixpkgs-lint -f /home/davidak/nixpkgs/ -p ioping
=== Package meta information ===

ioping: Lacks a license

=== Package name collisions ===

=== Bottom line ===
Number of packages: 1
Number of bad names: 0
Number of missing maintainers: 0
Number of missing platforms: 0
Number of missing licenses: 1
Number of missing descriptions: 0
Number of bad descriptions: 0
Number of name collisions: 0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9966
