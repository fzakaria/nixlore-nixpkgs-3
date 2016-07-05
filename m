From: "Christian Richter" <mail@christian-richter.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mop: fixed source url
Date: Tue, 05 Jul 2016 12:45:14 +0000
Message-ID: <16728.patch.cb8f9673ed86@nixpkgs.nixlore.dev>
In-Reply-To: <16728@nixpkgs.nixlore.dev>
References: <16728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16728/commits/cb8f9673ed8610bde461f2cc3956ecc76ef19d18
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mop/default.nix b/pkgs/applications/misc/mop/default.nix
index 58508e6b3a5f..c60c1220cfab 100644
--- a/pkgs/applications/misc/mop/default.nix
+++ b/pkgs/applications/misc/mop/default.nix
@@ -18,7 +18,7 @@ buildGoPackage rec {
 
   src = fetchgit {
     inherit rev;
-    url = "https://github.com/michaeldv/mop";
+    url = "https://github.com/mop-tracker/mop";
     sha256 = "0zp51g9i8rw6acs4vnrxclbxa5z1v0a0m1xx27szszp0rphcczkx";
   };
 
