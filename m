From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Racket package improvements
Date: Mon, 25 Jan 2016 17:03:09 +0000
Message-ID: <12611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12611
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Run `raco setup` after installing `racket`, otherwise some later runs of `raco pkg install` can try to build the documentation for some packages which are in the read-only nix-store.
- Added nightlies version of racket.

Concerning the nightlies, what's the best way to keep track of the lastest and greatest? Should I regularly submit a PR which just changes the commit and sha256, or is there a way to somewhat automate that?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12611
base-commit: 55b03266cfc25ae019af3cdd2cfcad0facdc68f2
