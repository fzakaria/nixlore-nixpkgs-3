From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hovercraft: nitpicks
Date: Tue, 06 Nov 2018 21:55:02 +0000
Message-ID: <49841.patch.5ac78febe2e4@nixpkgs.nixlore.dev>
In-Reply-To: <49841@nixpkgs.nixlore.dev>
References: <49841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49841/commits/5ac78febe2e4c2111b3adde16fb816fe252b1069
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hovercraft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/hovercraft/default.nix b/pkgs/applications/misc/hovercraft/default.nix
index dd0ed8511f63..ba23078bba93 100644
--- a/pkgs/applications/misc/hovercraft/default.nix
+++ b/pkgs/applications/misc/hovercraft/default.nix
@@ -30,6 +30,6 @@ buildPythonApplication rec {
     description = "Makes impress.js presentations from reStructuredText";
     homepage = https://github.com/regebro/hovercraft;
     license = licenses.mit;
-    maintainers = with maintainers;[ goibhniu makefu ];
+    maintainers = with maintainers; [ goibhniu makefu ];
   };
 }
