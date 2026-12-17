From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbusd: 0.5.3 -> 0.5.4
Date: Thu, 17 Dec 2026 14:05:17 +0000
Message-ID: <603782.patch.6ee9ae822ecf@nixpkgs.nixlore.dev>
In-Reply-To: <603782@nixpkgs.nixlore.dev>
References: <603782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603782/commits/6ee9ae822ecffac655e835c5da21a7e8f63a6c8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbusd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbusd/package.nix b/pkgs/by-name/mb/mbusd/package.nix
index 67978cda517f..4a6b49fc6335 100644
--- a/pkgs/by-name/mb/mbusd/package.nix
+++ b/pkgs/by-name/mb/mbusd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mbusd";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "3cky";
     repo = "mbusd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JCDDoyDh1mlnZSfthKfFT+NjVAm3Menzm5FvfMgQYmw=";
+    hash = "sha256-P2o13Drs5X2kjYo0TtbzuUc85KtaECLPQR+lHnZzQP0=";
   };
 
   nativeBuildInputs = [
