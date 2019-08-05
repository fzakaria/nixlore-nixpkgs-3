From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lua*Packages.cqueues: fixup darwin build
Date: Mon, 05 Aug 2019 20:13:12 +0000
Message-ID: <66112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Build broken by 265692f9f.

###### Things done
I verified that no rebuild happens on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66112
base-commit: bd5a8797cc77628aa8ae6af49454c01558d535d2
