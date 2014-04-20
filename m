From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add patch for GCC bug 58800.
Date: Sun, 20 Apr 2014 10:45:12 +0000
Message-ID: <2330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2330
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://gcc.gnu.org/bugzilla/show_bug.cgi?id=58800

I have not been able to test this due to nix wanting to rebuild lots of things before building gcc.
Patch was created with: `svn diff -r 203872:203873 http://gcc.gnu.org/svn/gcc/branches`

This should fix a crash in OpenSCAD: https://github.com/openscad/openscad/issues/514

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2330
base-commit: 552d66cd9e94f7e81043aa7becaaaa4b02e7ab6b
