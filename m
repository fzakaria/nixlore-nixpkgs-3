From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Updates mono, fsharp and monodevelop
Date: Tue, 18 Nov 2014 22:01:10 +0000
Message-ID: <5041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5041
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes monodoc, f-spot and gtk-sharp-1.
Adds gnome-sharp, a dependency of monodevelop.

I could build and run monodevelop. And with it build and run a C# hello world.

This probably needs more testing. Anyone interested ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5041
base-commit: 02e7a4d403798f3bdfe92283066f227732f886c8
