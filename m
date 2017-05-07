From: "John Ramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Missed the attribute name in all-packages.nix during rename.
Date: Sun, 07 May 2017 23:10:06 +0000
Message-ID: <25600.patch.c38207983a04@nixpkgs.nixlore.dev>
In-Reply-To: <25600@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600/commits/c38207983a04c3a6a17ce77e854ce2ffde207283
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c95a9078645..8b2193a45acf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15910,7 +15910,7 @@ with pkgs;
 
   thinkingRock = callPackage ../applications/misc/thinking-rock { };
 
-  nylas-mail = callPackage ../applications/networking/mailreaders/nylas-mail { };
+  nylas-mail-bin = callPackage ../applications/networking/mailreaders/nylas-mail-bin { };
 
   thunderbird = callPackage ../applications/networking/mailreaders/thunderbird {
     inherit (gnome2) libIDL;
