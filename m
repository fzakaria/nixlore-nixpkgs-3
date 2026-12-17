From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.roman: update license to zpl21
Date: Thu, 17 Dec 2026 21:32:54 +0000
Message-ID: <603944.patch.f7336eba5dcb@nixpkgs.nixlore.dev>
In-Reply-To: <603944@nixpkgs.nixlore.dev>
References: <603944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603944/commits/f7336eba5dcb03b00c7bbc57dc208a5bf43bb0db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/roman/default.nix b/pkgs/development/python-modules/roman/default.nix
index 13b0baba26ae..7451de4b8561 100644
--- a/pkgs/development/python-modules/roman/default.nix
+++ b/pkgs/development/python-modules/roman/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     description = "Integer to Roman numerals converter";
     changelog = "https://github.com/zopefoundation/roman/blob/${finalAttrs.version}/CHANGES.rst";
     homepage = "https://pypi.org/project/roman/";
-    license = lib.licenses.psfl;
+    license = lib.licenses.zpl21;
     maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "roman";
   };
