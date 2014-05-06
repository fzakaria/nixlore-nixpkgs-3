From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: sha fix
Date: Tue, 06 May 2014 20:41:02 +0000
Message-ID: <2547.patch.0b69cc6a3c62@nixpkgs.nixlore.dev>
In-Reply-To: <2547@nixpkgs.nixlore.dev>
References: <2547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2547/commits/0b69cc6a3c6286704837d242a57a13ec7f833360
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox-cli/default.nix b/pkgs/applications/networking/dropbox-cli/default.nix
index 6af15211a527..f7f2b6a22448 100644
--- a/pkgs/applications/networking/dropbox-cli/default.nix
+++ b/pkgs/applications/networking/dropbox-cli/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
   src = fetchurl {
     # Note: dropbox doesn't version this file. Annoying.
     url = "https://linux.dropbox.com/packages/dropbox.py";
-    sha256 = "0505k0xrhbmsv7g5phxxnz5wbff6m5gdsqyxkhd95wdi9d71c43c";
+    sha256 = "1hx27pn2l0mlrb5kjhbflpjhxradxrjhnrinrn5phriniacvybr9";
   };
 
   buildInputs = [ coreutils python ];
