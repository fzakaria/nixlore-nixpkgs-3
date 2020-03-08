From: "Ivan Timokhin" <dev@ivan.timokhin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] junicode: add ivan-timokhin to maintainers
Date: Sun, 08 Mar 2020 11:22:59 +0000
Message-ID: <82044.patch.63a2dca669cd@nixpkgs.nixlore.dev>
In-Reply-To: <82044@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044/commits/63a2dca669cd86181d03fa52f5724ae88dddf757
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/junicode/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
index f66515cce79a..950a909235f3 100644
--- a/pkgs/data/fonts/junicode/default.nix
+++ b/pkgs/data/fonts/junicode/default.nix
@@ -15,6 +15,7 @@ fetchzip {
   meta = {
     homepage = http://junicode.sourceforge.net/;
     description = "A Unicode font for medievalists";
+    maintainers = with lib.maintainers; [ ivan-timokhin ];
     license = lib.licenses.ofl;
   };
 }
