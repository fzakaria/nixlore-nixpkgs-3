From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atom: fixed typo in sha256 hash.
Date: Wed, 25 Mar 2020 06:30:08 +0000
Message-ID: <83340.patch.f77b107ef3a8@nixpkgs.nixlore.dev>
In-Reply-To: <83340@nixpkgs.nixlore.dev>
References: <83340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83340/commits/f77b107ef3a86690ce6882a09eed7968f8d48379
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 2433bac8e7f9..3a469a85e84e 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -10,7 +10,7 @@ let
     atom-beta = {
       version = "1.46.0";
       beta = 0;
-      sha256 = "129s850njk1nia74r5i8hkp4jnqvdmv628zr5mm2x4mcrcx0bj2";
+      sha256 = "129s850njk1nia74r5i8hkp4jnqvdmv628zr5mm2x4mcrcx0bj27";
     };
   };
 
