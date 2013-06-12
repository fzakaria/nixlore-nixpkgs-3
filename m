From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add slic3r, tool used in 3d printing
Date: Wed, 12 Jun 2013 20:09:28 +0000
Message-ID: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package Adds slic3r, a tool to generate movement commands for 3d printers from STL files. 

There are two things to note: It's a prerelease, as the current release causes problems with NixOS' perlPackages when using an older perl. Because it uses a newer perl, it displays a warning when running: (`Running Slic3r under Perl >= 5.16 is not supported nor recommended`). 

I ignored this error for the last two weeks and never noticed a problem when printing objects.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/614
base-commit: 6dbb6f78bb0f4e3e4495fef1664f51d40b85561f
