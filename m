From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix .sif saving inkscape
Date: Sat, 04 Mar 2017 18:13:23 +0000
Message-ID: <23494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23494
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
file -> save as -> .sif reports lxml python library not found. This fixes it.
Broken since 7ff1544981651b3e160a007884201ce7b914f335

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23494
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
