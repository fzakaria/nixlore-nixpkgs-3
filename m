From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datamodel-code-generator: add ilovelinux as maintainer
Date: Mon, 28 Sep 2026 12:22:21 +0000
Message-ID: <567856.patch.bf38f184f36e@nixpkgs.nixlore.dev>
In-Reply-To: <567856@nixpkgs.nixlore.dev>
References: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856/commits/bf38f184f36ead648b071aa3b16cfd1ba7a181ce
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamodel-code-generator/default.nix      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index cfaf09c260ba..beea7dc6ae09 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -132,7 +132,10 @@ buildPythonPackage (finalAttrs: {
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
