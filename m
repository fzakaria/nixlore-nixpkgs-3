From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Repository renamed (correct Capitalization)
Date: Mon, 10 Oct 2016 11:21:02 +0000
Message-ID: <19422.patch.0d534c2bca59@nixpkgs.nixlore.dev>
In-Reply-To: <19422@nixpkgs.nixlore.dev>
References: <19422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19422/commits/0d534c2bca5984aefac8301cd9f0fbe571b74e8f
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtpass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
index c9d5aa0dce9d..eee2dffb0e1c 100644
--- a/pkgs/applications/misc/qtpass/default.nix
+++ b/pkgs/applications/misc/qtpass/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner  = "IJHack";
-    repo   = "qtpass";
+    repo   = "QtPass";
     rev    = "v${version}";
     sha256 = "0jxb15jn6vv54wb2z52wv9b2mq38xff8akyzwj5xx2332bc9xra2";
   };
