From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.safelz4: 0.2.1 -> 0.3.0
Date: Sun, 13 Dec 2026 11:09:07 +0000
Message-ID: <601803.patch.d6dd9e599c1f@nixpkgs.nixlore.dev>
In-Reply-To: <601803@nixpkgs.nixlore.dev>
References: <601803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601803/commits/d6dd9e599c1fabf1a47c3e545162911e54b64c7b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213110907.ptWotarw-fVeyc7vode0rOd3_jsFTkU9YnbjjXC9PAI@z>

---
 pkgs/development/python-modules/safelz4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
index 78e649db750c..3e0ad77b8467 100644
--- a/pkgs/development/python-modules/safelz4/default.nix
+++ b/pkgs/development/python-modules/safelz4/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "safelz4";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LVivona";
     repo = "safelz4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nbvycbpt5TzwBZnbQT81savLprH9E0zq6eN3Qxi0/jI=";
+    hash = "sha256-f9NSeY49jmurNbaxl9wH12Y1KeZxitIYerpUJXXHznk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-lJeEdaeMSyG1egRbMPepPfVPI1dL7hZS2bObZ3Rhopw=";
+    hash = "sha256-K+DGRk1fWmEAWG2vtNQNSBNXX7vsVxSh0mZy7vQ/nNU=";
   };
 
   build-system = [
