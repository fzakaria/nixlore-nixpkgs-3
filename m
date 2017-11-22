From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove the Travis build status image from the README
Date: Wed, 22 Nov 2017 18:58:15 +0000
Message-ID: <31945.patch.a04e8c89912f@nixpkgs.nixlore.dev>
In-Reply-To: <31945@nixpkgs.nixlore.dev>
References: <31945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31945/commits/a04e8c89912f374b9dd02fcd242a699ee451c936
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This information isn't useful anymore since we disabled all Travis CI
builds in 44917c46b1c398997a2e0786903000d44b6ab668.
---
 README.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/README.md b/README.md
index 64cfb25eac34..fbcdf785f75e 100644
--- a/README.md
+++ b/README.md
@@ -1,6 +1,5 @@
 [<img src="http://nixos.org/logo/nixos-hires.png" width="500px" alt="logo" />](https://nixos.org/nixos)
 
-[![Build Status](https://travis-ci.org/NixOS/nixpkgs.svg?branch=master)](https://travis-ci.org/NixOS/nixpkgs)
 [![Code Triagers Badge](https://www.codetriage.com/nixos/nixpkgs/badges/users.svg)](https://www.codetriage.com/nixos/nixpkgs)
 
 Nixpkgs is a collection of packages for the [Nix](https://nixos.org/nix/) package
