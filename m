From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] util-linux: fix rtcwake(8) to search $PATH for shutdown(8)
Date: Thu, 01 Jan 2015 21:35:58 +0000
Message-ID: <5523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5523
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this? This makes "rtcwake -m off" actually work on NixOS without breaking it on other platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5523
base-commit: 6dc7771cdc6bc7eb57ef649b887ef3fa5582f30a
