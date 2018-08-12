From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/strings: guard against an easy mistake
Date: Sun, 12 Aug 2018 08:23:25 +0000
Message-ID: <44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would catch the bad `fwknop` flags fixed in 580cab57e4, during evaluation already.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44928
base-commit: 50674becf6fc5a1438fa158e519d7e7ee11c6d83
