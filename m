From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/nltk/default.nix
Date: Tue, 09 Apr 2019 09:25:34 +0000
Message-ID: <59204.patch.6dee8a1dee39@nixpkgs.nixlore.dev>
In-Reply-To: <59204@nixpkgs.nixlore.dev>
References: <59204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59204/commits/6dee8a1dee39ef4f1f1c45a607bfa786b4836fb2
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: couchemar <couchemar@yandex.ru>
---
 pkgs/development/python-modules/nltk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index 61fd8076f921..9ae4f00b495b 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   # TODO: remove patch during update to new version
   patches = [
     (fetchpatch {
-      url = "https://github.com/nltk/nltk/commit/3966111cbf2f35fb86082b2f12acd90d75e9b8bb.patch";
+      url = https://github.com/nltk/nltk/commit/3966111cbf2f35fb86082b2f12acd90d75e9b8bb.patch;
       includes = [ "setup.py" ];
       sha256 = "1sxafnvf6nzv6d996xc1rys06x62s36swgpfqhsyh6l1lj7y38jw";
     })
