From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] twolame: use sri hash
Date: Mon, 28 Dec 2026 23:05:39 +0000
Message-ID: <608708.patch.e9275bcd0c9a@nixpkgs.nixlore.dev>
In-Reply-To: <608708@nixpkgs.nixlore.dev>
References: <608708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608708/commits/e9275bcd0c9ac8af5aa632456620f05555055d03
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twolame/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tw/twolame/package.nix b/pkgs/by-name/tw/twolame/package.nix
index aa8e98d87e6f..e36a2b3741ff 100644
--- a/pkgs/by-name/tw/twolame/package.nix
+++ b/pkgs/by-name/tw/twolame/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     owner = "njh";
     repo = "twolame";
     rev = "977c8ac55d8ca6d5f35d1d413a119dac2b3b0333";
-    sha256 = "1rq3yc8ygzdqid9zk6pixmm4w9sk2vrlx217lhn5bjaglv7iyf7x";
+    hash = "sha256-/Tgfz6ZPyVUspCeITvMWUydOau3xmvlTi7j95xHzA+c=";
   };
 
   nativeBuildInputs = [
