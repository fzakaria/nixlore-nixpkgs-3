From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asusrouter: 1.21.4 -> 2.0.1
Date: Tue, 22 Dec 2026 02:26:31 +0000
Message-ID: <605820.patch.67e227039a16@nixpkgs.nixlore.dev>
In-Reply-To: <605820@nixpkgs.nixlore.dev>
References: <605820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605820/commits/67e227039a160b2f13327ca5959e5b291e683645
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asusrouter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asusrouter/default.nix b/pkgs/development/python-modules/asusrouter/default.nix
index d2cf6aaa48e1..083844975100 100644
--- a/pkgs/development/python-modules/asusrouter/default.nix
+++ b/pkgs/development/python-modules/asusrouter/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "asusrouter";
-  version = "1.21.4";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Vaskivskyi";
     repo = "asusrouter";
     tag = version;
-    hash = "sha256-FEyIbPNHS56KxUhgvSO6FjB+5i/xmak84QaUXeHVDjk=";
+    hash = "sha256-W5+Aafi4k7U+8Pi7Fk6ZmpJ2u9QeFFC5fazWsILFGUw=";
   };
 
   postPatch = ''
