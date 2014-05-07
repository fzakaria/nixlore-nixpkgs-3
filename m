From: "relrod" <relrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use `find` instead of cp for installFonts.
Date: Wed, 07 May 2014 08:03:52 +0000
Message-ID: <2552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2552
X-GitHub-Login: relrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows fonts to be installed from anywhere in an unzipped file
rather than having to cd deep into the directory and come back out in
order for e.g. `forceCopy` to work correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2552
base-commit: 8f5fea5ab01106f4043b0e2dbac07d10017c1c22
