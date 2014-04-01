From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] added mtpfs to mount MTP devices via usb using FUSE
Date: Tue, 01 Apr 2014 11:58:23 +0000
Message-ID: <2094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2094
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

two comments:
- mtpfs does not work for my samsung S2 but other reported this issue as well. might be related to the libmtp version and not to the way i package it
- **i don't understand why libmad and libid3tag wasn't found by configure automatically**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2094
base-commit: 886320136e2d7640bf3dd1634c72611a3d1c21cc
