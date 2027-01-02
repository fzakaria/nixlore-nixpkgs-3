From: "Om Shingare" <omshingare120@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkpwn: add igotlinux to maintainers
Date: Sat, 02 Jan 2027 04:38:57 +0000
Message-ID: <610433.patch.7547d516a39a@nixpkgs.nixlore.dev>
In-Reply-To: <610433@nixpkgs.nixlore.dev>
References: <610433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610433/commits/7547d516a39ab0e74d88628797d708b459ce9a26
X-GitHub-Login: igotlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkpwn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/checkpwn/package.nix b/pkgs/by-name/ch/checkpwn/package.nix
index 23c2e367f3f6..7907b2dc15bd 100644
--- a/pkgs/by-name/ch/checkpwn/package.nix
+++ b/pkgs/by-name/ch/checkpwn/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/brycx/checkpwn";
     changelog = "https://github.com/brycx/checkpwn/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ igotlinux ];
     mainProgram = "checkpwn";
   };
 })
