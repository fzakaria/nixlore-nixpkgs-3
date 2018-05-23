From: "Andy" <3648487+ayyjayess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmailieer: 0.6 -> 0.8
Date: Wed, 23 May 2018 14:57:39 +0000
Message-ID: <40997.patch.39335460bbf2@nixpkgs.nixlore.dev>
In-Reply-To: <40997@nixpkgs.nixlore.dev>
References: <40997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40997/commits/39335460bbf27004c17fb10e469d2f41620a345a
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gmailieer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/gmailieer/default.nix b/pkgs/applications/networking/gmailieer/default.nix
index c3085519ec4c..d8c0aed10a1b 100644
--- a/pkgs/applications/networking/gmailieer/default.nix
+++ b/pkgs/applications/networking/gmailieer/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   name = "gmailieer";
-  version = "0.6";
+  version = "0.8";
 
   src = fetchFromGitHub {
     owner = "gauteh";
     repo = "gmailieer";
     rev = "v${version}";
-    sha256 = "1z7r78ck81l8xdpjynjv8dfm4j0p6a1cbzgdckp41id27sq1vc76";
+    sha256 = "0m6q9m6bhh3gl863ph639bjmp8clpz55mhbxqzj6hmfr0dik0ls3";
   };
 
   propagatedBuildInputs = with python3Packages; [
