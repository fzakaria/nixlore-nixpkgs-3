From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] brutalmaze: add iedame to maintainers
Date: Wed, 30 Dec 2026 00:03:41 +0000
Message-ID: <609206.patch.8a6944a56ab7@nixpkgs.nixlore.dev>
In-Reply-To: <609206@nixpkgs.nixlore.dev>
References: <609206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609206/commits/8a6944a56ab7df21de254cdd431d1da0754a1956
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/br/brutalmaze/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index 1eeca2838e57..acdd7bd68ea9 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -65,6 +65,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "brutalmaze";
     homepage = "https://brutalmaze.readthedocs.io";
     license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.McSinyx ];
+    maintainers = with lib.maintainers; [
+      iedame
+      McSinyx
+    ];
   };
 })
