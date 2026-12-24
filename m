From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: 26.12.1 -> 26.12.2
Date: Thu, 24 Dec 2026 01:42:02 +0000
Message-ID: <606734.patch.6db1a3967f14@nixpkgs.nixlore.dev>
In-Reply-To: <606734@nixpkgs.nixlore.dev>
References: <606734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606734/commits/6db1a3967f14883821e500282d0e639521deca91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 658e51dd6d17..5e8ade60b84e 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -24,16 +24,16 @@ let
 in
 phpPackage.buildComposerProject2 rec {
   pname = "librenms";
-  version = "26.12.1";
+  version = "26.12.2";
 
   src = fetchFromGitHub {
     owner = "librenms";
     repo = "librenms";
     tag = version;
-    hash = "sha256-OTkJEHrvRmbhOtpXQLMqhBYyumw50qkK2DkuyaylkKU=";
+    hash = "sha256-twdBt9bebtwHmMy8jIHmbCxW5nCjg/ElUNeBV5B/mTg=";
   };
 
-  vendorHash = "sha256-q4/pncXSDsWC6IF0XbBIGg7GNmuLoJ/cLltuloQ6Tws=";
+  vendorHash = "sha256-ejW9lsI1sRAt8hdPbSl6TtgXKeVD2SiKER0s1pZhGak=";
 
   php = phpPackage;
 
