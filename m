From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gogcli: add caverav to maintainers
Date: Sun, 27 Dec 2026 00:11:11 +0000
Message-ID: <607824.patch.e038d0cfeab5@nixpkgs.nixlore.dev>
In-Reply-To: <607824@nixpkgs.nixlore.dev>
References: <607824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607824/commits/e038d0cfeab5868a2c5d7aa3c420697e5736434a
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index a1403e355c70..ebf5d6cf9bd6 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -41,6 +41,7 @@ buildGo127Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       macalinao
       rschaffar
+      caverav
     ];
     mainProgram = "gog";
   };
