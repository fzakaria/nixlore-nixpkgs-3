From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install clojure and leiningen into the same environment
Date: Wed, 29 Oct 2014 18:30:41 +0000
Message-ID: <4720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4720
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With leiningen already installed:

```
$ nix-env -i clojure
installing ‘clojure-1.6.0’
building path(s) ‘/nix/store/w98fhpm1bikhl0sy3gzq6srpz9v1i6bm-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/hdz9wcfdhs9gsr8vpikrhdjlld571hpk-clojure-1.6.0/share/java/clojure.jar’ and ‘/nix/store/acyzkn23ji7zd6h07cy24s529hzizizm-leiningen-2.5.0/share/java/clojure.jar’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/mrg2kbipa3zf8739dhpc4iqppv46g2rw-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/mrg2kbipa3zf8739dhpc4iqppv46g2rw-user-environment.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4720
