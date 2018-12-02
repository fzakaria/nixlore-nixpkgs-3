From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support writers: content can be string or file
Date: Sun, 02 Dec 2018 00:02:19 +0000
Message-ID: <51353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51353
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.writers also take a path to a file instead of only a string. This has been suggested in https://github.com/NixOS/nixpkgs/pull/49290#issuecomment-442564997 
Also a little bit of code cleanup.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51353
base-commit: 33b9aa4f35fdc0220987c7f87c1204b5b76f21ad
