From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] toluapp: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:15 +0000
Message-ID: <608806.patch.abce5093521e@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/abce5093521e5161af6d9d98888522e9de712fb4
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/to/toluapp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toluapp/package.nix b/pkgs/by-name/to/toluapp/package.nix
index b0cebcfca424..fefa28042964 100644
--- a/pkgs/by-name/to/toluapp/package.nix
+++ b/pkgs/by-name/to/toluapp/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/LuaDist/toluapp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ colinsane ];
-    mainProgram = "tolua++";
+    mainProgram = "toluapp";
     platforms = with lib.platforms; unix;
   };
 })
