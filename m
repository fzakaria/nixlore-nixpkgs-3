From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] python3Packages.datamodel-code-generator: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:49 +0000
Message-ID: <606072.patch.85630c003014@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/85630c003014ab79151479347e78647a890050dc
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamodel-code-generator/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index cfaf09c260ba..fe2713598962 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -132,7 +132,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/datamodel-code-generator/datamodel-code-generator";
     changelog = "https://github.com/datamodel-code-generator/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "datamodel-codegen";
   };
 })
