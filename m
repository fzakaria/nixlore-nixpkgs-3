From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phantomjs: provide builds for 2.0?
Date: Thu, 02 Apr 2015 15:42:39 +0000
Message-ID: <7136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7136
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PhantomJS isn't built currently, but uses the binary builds.

There are no (official) binary builds available though currently, because of
internal issues (https://github.com/ariya/phantomjs/issues/12948).

Since building PhantomJS from source is rather intense, I was hoping for nixpkgs
to provide it.

From https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/phantomjs/default.nix:

```
# I chose to use the binary build for now.
# The source version is quite nasty to compile
# because it has bundled a lot of external libraries (like QT and Webkit)
# and no easy/nice way to use the system versions of these
```

Would it be possible and feasible to have a nixpkg which doesn't use the system versions of the libraries?

/cc @bluescreen303

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7136
