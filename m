From: "nek0" <nek0@chelnok.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix hash
Date: Sun, 30 Sep 2018 01:30:25 +0000
Message-ID: <47545.patch.54ac8b61fa51@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545/commits/54ac8b61fa5136ef0288de449ed1075b8fd0c9c6
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index 25bf5fc90a5c..d03630928d39 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "OpenRA";
     repo = "OpenRA";
     rev = "release-${version}";
-    sha256 = "05c6vrmlgzfxgfx1idqmp6czmr079px3n57q5ahnwzqvcl11a2jj";
+    sha256 = "1pgi3zaq9fwwdq6yh19bwxscslqgabjxkvl9bcn1a5agy4bfbqk5";
 
     extraPostFetch = ''
       sed -i 's,curl,curl --insecure,g' $out/thirdparty/{fetch-thirdparty-deps,noget}.sh
