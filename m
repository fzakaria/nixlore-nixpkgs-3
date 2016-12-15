From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crazy idea: run ShellCheck on scripts, mkDerivation, runCommand, etc.
Date: Thu, 15 Dec 2016 05:53:18 +0000
Message-ID: <21166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21166
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we could easily run ShellCheck on scripts found in `writeScript`, `mkDerivation`'s various steps, `runCommand`, etc. during instantiation? At the very least options could be added to these library tools that would do it. I think it would make developing nix derivations much easier.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21166
