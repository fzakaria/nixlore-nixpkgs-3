From: "Sander Hollaar" <git@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 18.03-pcsc-lite-not-found - wrong hash
Date: Sun, 10 Jun 2018 11:36:13 +0000
Message-ID: <41791.patch.469587214616@nixpkgs.nixlore.dev>
In-Reply-To: <41791@nixpkgs.nixlore.dev>
References: <41791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41791/commits/469587214616ba3ec30d6babc6ab9e83f32704d7
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 1fd10674657e..a2c6ff52663d 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     # This URL changes in unpredictable ways, so it is not sensible
     # to put a version variable in there.
     url = "https://pcsclite.apdu.fr/files/pcsc-lite-1.8.23.tar.bz2";
-    sha256 = "09b7a79hjkgiyvhyvwf8gpxaf8b7wd0342hx6zrpd269hhfbjvwy";
+    sha256 = "1jc9ws5ra6v3plwraqixin0w0wfxj64drahrbkyrrwzghqjjc9ss";
   };
 
   patches = [ ./no-dropdir-literals.patch ];
