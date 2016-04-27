From: "Hannu Hartikainen" <hannu.hartikainen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silver-searcher: add alias "ag"
Date: Wed, 27 Apr 2016 12:57:25 +0000
Message-ID: <15026.patch.e3e502e37a41@nixpkgs.nixlore.dev>
In-Reply-To: <15026@nixpkgs.nixlore.dev>
References: <15026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15026/commits/e3e502e37a41f6ce4679124d926036230f5e8cfc
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a10973312f33..5633ccb7b82f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3208,6 +3208,7 @@ in
   silc_server = callPackage ../servers/silc-server { };
 
   silver-searcher = callPackage ../tools/text/silver-searcher { };
+  ag = self.silver-searcher;
 
   simplescreenrecorder = callPackage ../applications/video/simplescreenrecorder { };
 
