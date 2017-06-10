From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: symlinkJoin doesn't work on WSL
Date: Sat, 10 Jun 2017 21:23:04 +0000
Message-ID: <26506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26506
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gist: https://gist.github.com/pikajude/3f74757757500ab57157c1606f3aa2f9

`lndir -silent $foo $bar` fails if the subdirectories in `bar` match those of `foo` (which is always true when trying to build a GHC package environment)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26506
