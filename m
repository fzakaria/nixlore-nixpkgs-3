From: "karltk" <karltk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildr_1_4_7 comes with serious regressions; restore buildr_1_4_6
Date: Sat, 18 Aug 2012 17:01:38 +0000
Message-ID: <111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111
X-GitHub-Login: karltk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildr_1_4_7 in is a rubygem for the Apache Buildr build system.

The upstream 1.4.7 release of Buildr has a few serious regressions compared with version 1.4.6 that prevent some projects from compiling with Buildr 1.4.7. 

Would it be possible to keep the (old) expression for 1_4_6 around, alongside 1_4_7?

There should be a way for nix expressions to specify a composition with 1_4_6 specifically (for projects that are hit by the regression).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111
