From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/85] python: zope.interface: 4.4.2 -> 4.4.3
Date: Mon, 01 Jan 2018 09:50:32 +0000
Message-ID: <33269.patch.5b957da32dce@nixpkgs.nixlore.dev>
In-Reply-To: <33269@nixpkgs.nixlore.dev>
References: <33269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33269/commits/5b957da32dce45967c4416cc3ee5572db37e029a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zope_interface/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope_interface/default.nix b/pkgs/development/python-modules/zope_interface/default.nix
index 7af2d11e25c5..32f756a3cdd6 100644
--- a/pkgs/development/python-modules/zope_interface/default.nix
+++ b/pkgs/development/python-modules/zope_interface/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "zope.interface";
-  version = "4.4.2";
+  version = "4.4.3";
   name = "${pname}-${version}";
   
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4e59e427200201f69ef82956ddf9e527891becf5b7cde8ec3ce39e1d0e262eb0";
+    sha256 = "d6d26d5dfbfd60c65152938fcb82f949e8dada37c041f72916fef6621ba5c5ce";
   };
 
   propagatedBuildInputs = [ zope_event ];
