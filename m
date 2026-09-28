From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datamodel-code-generator: add ilovelinux as maintainer
Date: Mon, 28 Sep 2026 12:22:21 +0000
Message-ID: <567856.patch.f9c49a6aa60e@nixpkgs.nixlore.dev>
In-Reply-To: <567856@nixpkgs.nixlore.dev>
References: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856/commits/f9c49a6aa60efa1750fe5529b9e9a1a62b1781a4
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamodel-code-generator/default.nix      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 893997fea924..7a5f0797e492 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -133,7 +133,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/datamodel-code-generator/datamodel-code-generator";
     changelog = "https://github.com/datamodel-code-generator/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = with lib.maintainers; [
+      ilovelinux
+      tochiaha
+    ];
     mainProgram = "datamodel-codegen";
   };
 })
