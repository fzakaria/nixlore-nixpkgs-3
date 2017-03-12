From: "Bo Bakker" <bobakk3r@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Changed buildInputs to nativeBuildInputs
Date: Sun, 12 Mar 2017 00:32:33 +0000
Message-ID: <23772.patch.4edde1d361c2@nixpkgs.nixlore.dev>
In-Reply-To: <23772@nixpkgs.nixlore.dev>
References: <23772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23772/commits/4edde1d361c297fa1b256695c5862eee2fab644f
X-GitHub-Login: bobakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/caf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/caf/default.nix b/pkgs/development/libraries/caf/default.nix
index 4c2bd13fd577..85219f16453c 100644
--- a/pkgs/development/libraries/caf/default.nix
+++ b/pkgs/development/libraries/caf/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0202nsdriigdh6sxi1k3hddvmf1x54qpykbvf2ghfhzyh0m1q7j2";
   };
 
-  buildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "An open source implementation of the actor model in C++";
