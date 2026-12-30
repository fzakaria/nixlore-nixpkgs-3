From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssdp: 1.4.0 -> 1.5.0
Date: Wed, 30 Dec 2026 08:43:40 +0000
Message-ID: <609336.patch.0f463365d190@nixpkgs.nixlore.dev>
In-Reply-To: <609336@nixpkgs.nixlore.dev>
References: <609336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609336/commits/0f463365d190d605bbdbeeeca20f501cbdef1d1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
index 6b19f09847b8..344b00cf214a 100644
--- a/pkgs/development/python-modules/ssdp/default.nix
+++ b/pkgs/development/python-modules/ssdp/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ssdp";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "ssdp";
     tag = finalAttrs.version;
-    hash = "sha256-FwauyVDNTgWlXe6Sm6XNoZ6RMLSV6alq+mVCfVs0vLI=";
+    hash = "sha256-h+wF86epdcpgAjMVTJuzJwBPfmdTCzgzGWoMggbPLgE=";
   };
 
   build-system = [
