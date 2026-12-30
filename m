From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solaredge-web: 0.5.1 -> 0.5.2
Date: Wed, 30 Dec 2026 12:01:44 +0000
Message-ID: <609403.patch.e1f33a83c16d@nixpkgs.nixlore.dev>
In-Reply-To: <609403@nixpkgs.nixlore.dev>
References: <609403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609403/commits/e1f33a83c16d86fe97f9e7c0de30584735863a4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/solaredge-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/solaredge-web/default.nix b/pkgs/development/python-modules/solaredge-web/default.nix
index d796c4f9fb64..97e66e9c81d7 100644
--- a/pkgs/development/python-modules/solaredge-web/default.nix
+++ b/pkgs/development/python-modules/solaredge-web/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "solaredge-web";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Solarlibs";
     repo = "solaredge-web";
     tag = "v${version}";
-    hash = "sha256-BPjBKoOUB6cKlh48NczIfAcFoRKioxoVkljfJUq42YI=";
+    hash = "sha256-KYjogAxCCnjs08uHFmLE0dBXVRONbiki5mA5Sli9MQQ=";
   };
 
   build-system = [ setuptools ];
