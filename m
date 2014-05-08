From: "Benjamin Podszun" <dar@darklajid.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: Bump dropbox-cli to 1.6.2
Date: Thu, 08 May 2014 14:02:21 +0000
Message-ID: <2574.patch.c419ecaf5ffe@nixpkgs.nixlore.dev>
In-Reply-To: <2574@nixpkgs.nixlore.dev>
References: <2574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2574/commits/c419ecaf5ffef1af5f069f0f84b952931a62741b
X-GitHub-Login: darklajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/dropbox-cli/default.nix b/pkgs/applications/networking/dropbox-cli/default.nix
index 6af15211a527..40523555dd16 100644
--- a/pkgs/applications/networking/dropbox-cli/default.nix
+++ b/pkgs/applications/networking/dropbox-cli/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation {
   # 1.6.0 because it's the only version mentioned in the script
-  name = "dropbox-cli-1.6.0";
+  name = "dropbox-cli-1.6.2";
 
   src = fetchurl {
     # Note: dropbox doesn't version this file. Annoying.
     url = "https://linux.dropbox.com/packages/dropbox.py";
-    sha256 = "0505k0xrhbmsv7g5phxxnz5wbff6m5gdsqyxkhd95wdi9d71c43c";
+    sha256 = "1hx27pn2l0mlrb5kjhbflpjhxradxrjhnrinrn5phriniacvybr9";
   };
 
   buildInputs = [ coreutils python ];
