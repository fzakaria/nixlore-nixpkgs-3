From: "krisajenkins" <krisajenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updating Elm packages.
Date: Mon, 19 Jan 2015 09:34:20 +0000
Message-ID: <5844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5844
X-GitHub-Login: krisajenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes updates to elm -compiler, -make, -package and -reactor.
-repl's test suite currently breaks.

The build for elm-reactor could be more concise, but it's clean. The
final build step for elm-reactor ultimately relies on elm-package
downloading some libraries, so anything radically better would probably
need nix to step in and somehow emulate elm-package. That would take
more knowledge about elm & nix than I have...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5844
base-commit: c163baca3bf09af9431bc2c00a642282f5e64776
