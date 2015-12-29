From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchFromBitbucket` should strip .hg_archival.txt files before hashing
Date: Tue, 29 Dec 2015 04:49:57 +0000
Message-ID: <12012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12012
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/12002 remarks that the hash changed in `fetchFromBitbucket` (even with `fetchzip`), and I think the .hg_archival.txt file contains non-local information about tags.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12012
