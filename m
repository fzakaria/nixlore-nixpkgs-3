From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.looptime: 0.9 -> 0.10
Date: Sat, 26 Dec 2026 10:36:58 +0000
Message-ID: <607587.patch.888fe113bb54@nixpkgs.nixlore.dev>
In-Reply-To: <607587@nixpkgs.nixlore.dev>
References: <607587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607587/commits/888fe113bb545ae41b4a06dd444513bfd200fa7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/looptime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/looptime/default.nix b/pkgs/development/python-modules/looptime/default.nix
index e36eed323ab4..2ef0cbe22952 100644
--- a/pkgs/development/python-modules/looptime/default.nix
+++ b/pkgs/development/python-modules/looptime/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "looptime";
-  version = "0.9";
+  version = "0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "looptime";
     tag = finalAttrs.version;
-    hash = "sha256-fhqf7S+wjai9ZwYr88TbWXOxudw5MavhpKB+azwIxUA=";
+    hash = "sha256-qX6PsPEm4+oxkt0k+9wUr+ddPip33wh88LesjsxPDqo=";
   };
 
   build-system = [
