From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Documentation: fix usage of useChapters
Date: Sat, 05 Mar 2016 23:10:19 +0000
Message-ID: <13700.patch.0ed331cf0978@nixpkgs.nixlore.dev>
In-Reply-To: <13700@nixpkgs.nixlore.dev>
References: <13700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13700/commits/0ed331cf0978db7346817d8a230b865f19556f11
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index 7583813c94f1..5c97bc32a889 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -45,11 +45,11 @@ stdenv.mkDerivation {
   + toDocbook {
       inputFile = ./introduction.md;
       outputFile = "introduction.xml";
+      useChapters = true;
     }
   + toDocbook {
       inputFile = ./languages-frameworks/python.md;
       outputFile = "./languages-frameworks/python.xml";
-      useChapters = true;
     }
   + toDocbook {
       inputFile = ./haskell-users-guide.md;
