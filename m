From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.nvidiaPackages.legacy_580: 580.196.07 -> 580.196.11
Date: Fri, 25 Dec 2026 22:49:49 +0000
Message-ID: <607425.patch.b644348e2c52@nixpkgs.nixlore.dev>
In-Reply-To: <607425@nixpkgs.nixlore.dev>
References: <607425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607425/commits/b644348e2c52460c56b589d6227417d7cc0f6e72
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225224949.HXw8UDT95HBk56FKsua88yF-X_Ff9MiTbF0y3rPWxKw@z>

Fixes gh-607411
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 76e96b108c8b..eb2cdc8aee16 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -124,12 +124,12 @@ rec {
 
   # LTSB supported until Aug 2028
   legacy_580 = generic {
-    version = "580.196.07";
-    sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
-    sha256_aarch64 = "sha256-W30jGaHlIoy0emfgdzOlq/thTNjUNQp1AhECI0PSfu0=";
-    openSha256 = "sha256-vCC4RST8aILkEgmM9i29UEyLORLQ5eRvX2LgNypsO4U=";
-    settingsSha256 = "sha256-j7ENxh4VYIirMJSVVs2ei+NQULW5an8s4VQEwhVAqhc=";
-    persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
+    version = "580.196.11";
+    sha256_64bit = "sha256-/8mehS0xzA0B0kajU3TI/xgDW0rbMo6tTNBu+HjaxX4=";
+    sha256_aarch64 = "sha256-OEmotMtzovJ/jjGL6z+Dm9ClpbVqyS89yykymgvGzAQ=";
+    openSha256 = "sha256-A2N5vzN2ytANW/XN7JxdnGeGK3hl/TTJTwr7NdUPg+E=";
+    settingsSha256 = "sha256-ofNYUxXGOtC5F1X1C04pd/3JFV931ovWDatkiId9nzA=";
+    persistencedSha256 = "sha256-cb0YHUtOg7LCXVzfak6j567DW2SN3tTReFMOL/QT7Zc=";
   };
 
   # Last one without the bug reported here:
