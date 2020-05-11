From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 4.11.12 -> 4.14.5
Date: Mon, 11 May 2020 23:17:34 +0000
Message-ID: <87636.patch.aa46ef6d4141@nixpkgs.nixlore.dev>
In-Reply-To: <87636@nixpkgs.nixlore.dev>
References: <87636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87636/commits/aa46ef6d414169e32d4acce27f695e61f6274f9e
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 6d0a19334dec..0a6654b613b7 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -39,13 +39,13 @@ let
 
 in mkDerivation rec {
   pname = "sdrangel";
-  version = "4.11.12";
+  version = "4.14.5";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     rev = "v${version}";
-    sha256 = "0zbx0gklylk8npb3wnnmqpam0pdxl40f20i3wzwwh4gqrppxywzx";
+    sha256 = "0syv1h7w76qph13hjx1gykn28xfy02b13fdpv0x0jnr99s1jq313";
     fetchSubmodules = false;
   };
 
