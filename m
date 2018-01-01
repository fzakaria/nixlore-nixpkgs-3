From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] python: decorator: 4.0.11 -> 4.1.2
Date: Mon, 01 Jan 2018 17:06:01 +0000
Message-ID: <33280.patch.f711fbdfcc89@nixpkgs.nixlore.dev>
In-Reply-To: <33280@nixpkgs.nixlore.dev>
References: <33280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33280/commits/f711fbdfcc894a981905d5b8a79e4e3fb98acfa6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/decorator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/decorator/default.nix b/pkgs/development/python-modules/decorator/default.nix
index 5cdbbfce77f6..e3ee3117501b 100644
--- a/pkgs/development/python-modules/decorator/default.nix
+++ b/pkgs/development/python-modules/decorator/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "decorator";
-  version = "4.0.11";
+  version = "4.1.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "953d6bf082b100f43229cf547f4f97f97e970f5ad645ee7601d55ff87afdfe76";
+    sha256 = "7cb64d38cb8002971710c8899fbdfb859a23a364b7c99dab19d1f719c2ba16b5";
   };
 
   meta = {
