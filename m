From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] default to including "man" in outputsToInstall
Date: Tue, 27 Feb 2018 16:31:03 +0000
Message-ID: <35884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35884
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #24717

In particular, `man tmux` works after installing tmux with `nix-env`.

This likely breaks things or is bad for some reason, but should work as a starting point.

TODO:

* [ ] Ensure NixOS `programs.man.enable = false;` works (as well as `= true`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35884
base-commit: f89f2478b89c3293d342b17efca3c6c559f52b68
