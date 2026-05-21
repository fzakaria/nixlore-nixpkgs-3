From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] email: fix version date
Date: Thu, 21 May 2026 14:28:17 +0000
Message-ID: <522675.patch.a28cd4e2d6bd@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/a28cd4e2d6bd4b36138d1f0cf1e6482bc017eac8
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/deanproxy/eMail/commit/7d23c8f508a52bd8809e2af4290417829b6bb5ae was made at 2016-08-08
---
 pkgs/by-name/em/email/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/email/package.nix b/pkgs/by-name/em/email/package.nix
index 4ab0524bc94b..53cde7ca0912 100644
--- a/pkgs/by-name/em/email/package.nix
+++ b/pkgs/by-name/em/email/package.nix
@@ -27,7 +27,7 @@ in
 
 stdenv.mkDerivation {
   pname = "email-git";
-  version = "unstable-2016-01-31";
+  version = "unstable-2016-08-08";
   src = eMailSrc;
 
   patches = [
