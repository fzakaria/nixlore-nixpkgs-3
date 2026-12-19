From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rbw: add self to maintainers
Date: Sat, 19 Dec 2026 13:16:26 +0000
Message-ID: <604652.patch.c221ee22e4ef@nixpkgs.nixlore.dev>
In-Reply-To: <604652@nixpkgs.nixlore.dev>
References: <604652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604652/commits/c221ee22e4ef0e41dbbf71ff5fd5ae058e683518
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219131626.jWJeXKPoJINY3ioFL51UoRRzv1548_w9CFwFbqfhg_M@z>

---
 pkgs/by-name/rb/rbw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index afafdd23f324..40d77554272f 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -80,6 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       albakham
       jasonxue1
+      pyrox0
     ];
     mainProgram = "rbw";
   };
