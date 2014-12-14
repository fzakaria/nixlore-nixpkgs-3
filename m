From: "Hakisho Nukama" <nukama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change timezone to UTC.
Date: Sun, 14 Dec 2014 15:04:31 +0000
Message-ID: <5332.patch.73615862f953@nixpkgs.nixlore.dev>
In-Reply-To: <5332@nixpkgs.nixlore.dev>
References: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332/commits/73615862f9535ce964d270162627da6d1654261b
X-GitHub-Login: Nukama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/timezone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/timezone.nix b/nixos/modules/config/timezone.nix
index c85922840770..63a395f43819 100644
--- a/nixos/modules/config/timezone.nix
+++ b/nixos/modules/config/timezone.nix
@@ -14,7 +14,7 @@ in
     time = {
 
       timeZone = mkOption {
-        default = "CET";
+        default = "UTC";
         type = types.str;
         example = "America/New_York";
         description = "The time zone used when displaying times and dates.";
