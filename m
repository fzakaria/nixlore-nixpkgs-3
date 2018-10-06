From: "Muhammad Herdiansyah" <herdiansyah@netc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bubblewrap: remove maintainership
Date: Sat, 06 Oct 2018 13:38:15 +0000
Message-ID: <47970.patch.76a75fa48587@nixpkgs.nixlore.dev>
In-Reply-To: <47970@nixpkgs.nixlore.dev>
References: <47970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47970/commits/76a75fa48587c4667f8f5cb6a9e39390b7fb498a
X-GitHub-Login: konimex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/bubblewrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/bubblewrap/default.nix b/pkgs/tools/admin/bubblewrap/default.nix
index c0c1e416b80f..ba07f75bb36d 100644
--- a/pkgs/tools/admin/bubblewrap/default.nix
+++ b/pkgs/tools/admin/bubblewrap/default.nix
@@ -15,6 +15,6 @@ stdenv.mkDerivation rec {
     description = "Unprivileged sandboxing tool";
     homepage = https://github.com/projectatomic/bubblewrap;
     license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ konimex ];
+    maintainers = with maintainers; [ ];
   };
 }
