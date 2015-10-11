From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] borgbackup: bump to 0.27.0 and rename to correct name borgbackup
Date: Sun, 11 Oct 2015 23:43:20 +0000
Message-ID: <10336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10336
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what i did:
- version bump to 0.27.0
- renamed from borg to borgbackup (which is the proper name)
- fixed a bug in borgbackup
- i compiles and main program, borg, seems to execute but did not do much further testing

i think it is save to merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10336
base-commit: 3d0c064d1b047975464272921561d41d28b4a2e2
