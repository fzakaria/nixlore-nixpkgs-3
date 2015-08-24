From: "Kosyrev Serge" <_deepfire@feelingofgreen.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chntpw: add myself as maintainer
Date: Mon, 24 Aug 2015 19:57:50 +0000
Message-ID: <9428.patch.432c43dabf94@nixpkgs.nixlore.dev>
In-Reply-To: <9428@nixpkgs.nixlore.dev>
References: <9428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9428/commits/432c43dabf944b2bf39aa2e4ae7d8358553c4365
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chntpw/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/chntpw/default.nix b/pkgs/tools/security/chntpw/default.nix
index a1aab355a3c3..814fb0ea0ecc 100644
--- a/pkgs/tools/security/chntpw/default.nix
+++ b/pkgs/tools/security/chntpw/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = http://pogostick.net/~pnh/ntpasswd/;
     description = "An utility to reset the password of any user that has a valid local account on a Windows system";
+    maintainers = with stdenv.lib.maintainers; [ deepfire ];
     license = licenses.gpl2;
   };
 }
