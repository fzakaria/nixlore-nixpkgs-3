From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/security/otpgen/default.nix
Date: Sat, 16 May 2020 10:19:00 +0000
Message-ID: <87935.patch.d50085373583@nixpkgs.nixlore.dev>
In-Reply-To: <87935@nixpkgs.nixlore.dev>
References: <87935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87935/commits/d50085373583fd3592ff35f011883104f2ad249f
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Louis Bettens <lourkeur@users.noreply.github.com>
---
 pkgs/tools/security/otpgen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
index 620c2c6c3ccd..9517f4ec14f4 100644
--- a/pkgs/tools/security/otpgen/default.nix
+++ b/pkgs/tools/security/otpgen/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     description = "MULTI-PURPOSE OTP TOKEN GENERATOR WRITTEN IN C++ AND QT WITH ENCRYPTION AND SYSTEM TRAY ICON. SUPPORTS TOTP, HOTP, AUTHY AND STEAM AND CUSTOM DIGIT LENGTHS AND PERIODS.";
     license = lib.licenses.mit;
     homepage = "https://github.com/magiruuvelvet/OTPGen";
-    maintainers = [ "Scott Hamilton <sgn'dot'hamilton'at'protonmail'dot'com>" ];
+    maintainers = with lib.maintainers; [ shamilton ];
     priority = "10";
     timeout = 3600;
     platforms = stdenv.lib.platforms.linux;
