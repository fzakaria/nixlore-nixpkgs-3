From: "Tom Hinton" <tom.hinton@cse.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add missing sha256sum to autorandr derivation
Date: Tue, 18 Mar 2014 10:16:45 +0000
Message-ID: <1978.patch.7b9485145df0@nixpkgs.nixlore.dev>
In-Reply-To: <1978@nixpkgs.nixlore.dev>
References: <1978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1978/commits/7b9485145df02c509fb9eaa6976b722f459f5795
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autorandr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
index 2c7505260a69..960d85ab6be6 100644
--- a/pkgs/tools/misc/autorandr/default.nix
+++ b/pkgs/tools/misc/autorandr/default.nix
@@ -16,6 +16,7 @@ in
     src = fetchgit {
       inherit rev;
       url = "https://github.com/wertarbyte/autorandr.git";
+      sha256 = "1x8agg6mf5jr0imw7dznr8kxyw970bf252bda9q7b0z4yksya2zd"; 
     };
 
     patchPhase = ''
