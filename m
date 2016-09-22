From: "Alexandre Px" <41px@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update default.nix
Date: Thu, 22 Sep 2016 19:17:04 +0000
Message-ID: <18845.patch.b96b5adbd3c3@nixpkgs.nixlore.dev>
In-Reply-To: <18845@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845/commits/b96b5adbd3c34949dd9096c47d45435625975923
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/c14/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index c4fb7e1056d5..a3d1c5fd73ad 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -20,6 +20,5 @@ buildGoPackage rec {
     description = "C14 is designed for data archiving & long-term backups.";
     homepage = "https://www.online.net/en/c14";
     license = licenses.mit;
-    maintainers = with maintainers; [ 41px ];
   };
 }
