From: "Kayo Phoenix" <kayo@illumium.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix PHP APC pecl package name
Date: Tue, 28 Apr 2015 13:01:12 +0000
Message-ID: <7615.patch.10ec3ce18223@nixpkgs.nixlore.dev>
In-Reply-To: <7615@nixpkgs.nixlore.dev>
References: <7615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7615/commits/10ec3ce182235573043adce76d182015c2a18ea4
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index ab5057010a3f..e083ed408f37 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -34,7 +34,7 @@ let self = with self; {
   };
 
   apc = buildPecl {
-    name = "apc-3.1.13";
+    name = "APC-3.1.13";
 
     sha256 = "1gcsh9iar5qa1yzpjki9bb5rivcb6yjp45lmjmp98wlyf83vmy2y";
   };
