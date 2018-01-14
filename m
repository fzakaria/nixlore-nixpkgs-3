From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python: discogs-client: 2.2.0 -> 2.2.1
Date: Sun, 14 Jan 2018 00:01:15 +0000
Message-ID: <33844.patch.761417a0a6f5@nixpkgs.nixlore.dev>
In-Reply-To: <33844@nixpkgs.nixlore.dev>
References: <33844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33844/commits/761417a0a6f5109f9a21188cea9939cbf8bacd68
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discogs_client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discogs_client/default.nix b/pkgs/development/python-modules/discogs_client/default.nix
index d6891b0e157f..ae56fd5f7e59 100644
--- a/pkgs/development/python-modules/discogs_client/default.nix
+++ b/pkgs/development/python-modules/discogs_client/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "discogs-client";
-  version = "2.2.0";
+  version = "2.2.1";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1kjm4zyxlkv8cjyd4zl0yslbkmfz4ga9nm3d2glpw3nmvmvajn40";
+    sha256 = "9e32b5e45cff41af8025891c71aa3025b3e1895de59b37c11fd203a8af687414";
   };
 
   propagatedBuildInputs = [ requests oauthlib ];
