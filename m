From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xca: fix package
Date: Tue, 20 May 2014 21:08:29 +0000
Message-ID: <2709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2709
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason library paths are not set at all for some libraries during the build(they were set, but not anymore). Wrapper with LD_LIBRARY_PATH set for relevant libraries is currently solution.

If you know better fix please let me know :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2709
base-commit: cd4063b99b9eabb83b92cbd3f0578a432aebb709
