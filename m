From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Change name attr to pname
Date: Wed, 25 Mar 2020 02:07:24 +0000
Message-ID: <83336.patch.e690c8001240@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336/commits/e690c8001240042318bfb28b0d9d82de2aa28405
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fitnesstrax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index c3d1ec9a73c4..3cf49ad4bb8d 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -7,13 +7,13 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  name = "fitnesstrax";
+  pname = "fitnesstrax";
   version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "luminescent-dreams";
     repo = "fitnesstrax";
-    rev = "${name}-${version}";
+    rev = "${pname}-${version}";
     sha256 = "1k6zhnbs0ggx7q0ig2abcnzprsgrychlpvsh6d36dw6mr8zpfkp7";
   };
 
