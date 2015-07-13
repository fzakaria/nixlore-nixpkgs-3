From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] heyefi service: make uploadDir path more generic and a string
Date: Mon, 13 Jul 2015 13:59:39 +0000
Message-ID: <8799.patch.9d485d9433e9@nixpkgs.nixlore.dev>
In-Reply-To: <8799@nixpkgs.nixlore.dev>
References: <8799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8799/commits/9d485d9433e98a7cde0be4867d844c42ac373ad5
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/heyefi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/heyefi.nix b/nixos/modules/services/networking/heyefi.nix
index 0f55c1a5b8f6..fc2b5a848578 100644
--- a/nixos/modules/services/networking/heyefi.nix
+++ b/nixos/modules/services/networking/heyefi.nix
@@ -32,7 +32,7 @@ in
       };
 
       uploadDir = mkOption {
-        example = /home/ryantm/picture;
+        example = "/home/username/pictures";
         description = ''
           The directory to upload the files to.
           '';
