From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jinja2-cli: add mattrobenolt to maintainers
Date: Fri, 01 Jan 2027 12:06:58 +0000
Message-ID: <610124.patch.663fd1bd4f95@nixpkgs.nixlore.dev>
In-Reply-To: <610124@nixpkgs.nixlore.dev>
References: <610124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610124/commits/663fd1bd4f95b3e9a49e15e5bec28d639f4f0bf7
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jinja2-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index 28880c5b5af8..4a3eb7d3a5c0 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -55,7 +55,10 @@ python3Packages.buildPythonApplication rec {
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
