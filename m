From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fido2: 2.2.1 -> 2.3.0
Date: Mon, 28 Dec 2026 02:48:12 +0000
Message-ID: <608311.patch.b93ad39fdd19@nixpkgs.nixlore.dev>
In-Reply-To: <608311@nixpkgs.nixlore.dev>
References: <608311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608311/commits/b93ad39fdd19bd84ae2211da3ee458418faa0423
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/Yubico/python-fido2/compare/2.2.1...2.3.0
* changelog: https://github.com/Yubico/python-fido2/releases/tag/2.3.0

Related to:

* split from #608243 due to mass rebuild
---
 pkgs/development/python-modules/fido2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fido2/default.nix b/pkgs/development/python-modules/fido2/default.nix
index 6329cfb442ef..05b4087d34a2 100644
--- a/pkgs/development/python-modules/fido2/default.nix
+++ b/pkgs/development/python-modules/fido2/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fido2";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-hXh0KKlMP46vcvD/MK+6mDtVmhsbeVyTMYyBtK1AYsQ=";
+    hash = "sha256-WeSd+B2PRxlmZI5pS+AvIafKLk6y+sOgPabbjFSqVtg=";
   };
 
   build-system = [ poetry-core ];
