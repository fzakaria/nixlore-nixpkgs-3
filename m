From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] global: refactor
Date: Mon, 11 May 2015 08:30:00 +0000
Message-ID: <7804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7804
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just cleans up `configureFlags` and `nativeBuildInputs`

I am not sure if there was a reason for the `--with-posix-sort=$(type -p sort)` hack, I switched it to use `--with-posix-sort=${coreutils}/bin/sort`

@pSub @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7804
base-commit: 1199d23a39a4ffd97476176b5fd29b36f8a5112d
