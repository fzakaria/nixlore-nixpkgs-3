From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Package 'zerofree'.
Date: Wed, 01 Apr 2015 16:52:33 +0000
Message-ID: <7127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7127
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether e2fsprogs really is the right dependency for

 #include <ext2fs/ext2fs.h>

It works when depending on e2fsprogs but I'm not sure whether that is indirect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7127
base-commit: 5a91f9a34db5c4271ac58410672d390c3253c120
