From: "Matt Robenolt" <m@robenolt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jinja2-cli: add mattrobenolt to maintainers
Date: Fri, 01 Jan 2027 20:52:09 +0000
Message-ID: <610283.patch.9555ba8e1588@nixpkgs.nixlore.dev>
In-Reply-To: <610283@nixpkgs.nixlore.dev>
References: <610283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610283/commits/9555ba8e15886785d237df83ca8c2dc92e1195e4
X-GitHub-Login: mattrobenolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jinja2-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index 88b8e63d37d6..9f32a5193eed 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -61,7 +61,10 @@ python3Packages.buildPythonApplication rec {
     description = "CLI for Jinja2";
     homepage = "https://github.com/mattrobenolt/jinja2-cli";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ jonasfranke ];
+    maintainers = with lib.maintainers; [
+      jonasfranke
+      mattrobenolt
+    ];
     mainProgram = "jinja2";
   };
 }
