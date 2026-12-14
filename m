From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionprobe: 1.4.1 -> 1.5.0
Date: Mon, 14 Dec 2026 12:21:39 +0000
Message-ID: <602301.patch.a73948d0b753@nixpkgs.nixlore.dev>
In-Reply-To: <602301@nixpkgs.nixlore.dev>
References: <602301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602301/commits/a73948d0b753bd75c22d9e3c3fd142c1b9f1462d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionprobe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionprobe/package.nix b/pkgs/by-name/on/onionprobe/package.nix
index 9adfbe0b3034..4a905c96d281 100644
--- a/pkgs/by-name/on/onionprobe/package.nix
+++ b/pkgs/by-name/on/onionprobe/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onionprobe";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    sha256 = "sha256-RcEsiYKeNEQil0qp1WzGU9HiCi8iXnPuGK65lcpHor4=";
+    sha256 = "sha256-PsVJhngdZwr7WXaM/67m/HKRmbPkDKEm3ZbCAZJY5VA=";
   };
 
   build-system = with python3Packages; [
