From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libev: make the url stable
Date: Fri, 03 Jul 2015 17:10:45 +0000
Message-ID: <8621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8621
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libev upstream moves all but the last versions of the tarball into the `Attic` subdirectory.  Funnily enough, the latest version is present there as well.

This commit makes the URL stable, by descending (ascending?) into `Attic`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8621
base-commit: 11cd596aea11b9f820e37aca80db57be1b3aa2d0
