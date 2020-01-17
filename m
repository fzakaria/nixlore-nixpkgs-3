From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Notion custom license: exclude
Date: Fri, 17 Jan 2020 03:05:18 +0000
Message-ID: <77855.patch.bdf32f33fa15@nixpkgs.nixlore.dev>
In-Reply-To: <77855@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855/commits/bdf32f33fa159bc5852475abc2a117ce7f5f13c0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 986b7fa1fdd9..e2f94e565ce2 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -536,11 +536,6 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     fullName  = "University of Illinois/NCSA Open Source License";
   };
 
-  notion_lgpl = {
-    url = "https://raw.githubusercontent.com/raboof/notion/master/LICENSE";
-    fullName = "Notion modified LGPL";
-  };
-
   nposl3 = spdx {
     spdxId = "NPOSL-3.0";
     fullName = "Non-Profit Open Software License 3.0";
