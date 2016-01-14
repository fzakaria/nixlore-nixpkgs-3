From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipfs: 0.3.10 -> 0.3.11
Date: Thu, 14 Jan 2016 06:10:47 +0000
Message-ID: <12377.patch.16782b7fc13e@nixpkgs.nixlore.dev>
In-Reply-To: <12377@nixpkgs.nixlore.dev>
References: <12377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12377/commits/16782b7fc13e7c5db0d640eee92c464586555e0f
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 58ffb307895b..49dd78c7c033 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -1805,11 +1805,11 @@ let
   };
 
   ipfs = buildFromGitHub{
-    rev = "f9dc4c726b770199f4ee64d97775d5fe8122814e";
-    date   = "2015-12-07";
+    rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
+    date   = "2016-01-12";
     owner  = "ipfs";
     repo   = "go-ipfs";
-    sha256 = "00p7kv6000bk6lbqqnnf4xy5pmd93fv6fihji3vn7br53645blaa";
+    sha256 = "1b7aimnbz287fy7p27v3qdxnz514r5142v3jihqxanbk9g384gcd";
     disabled = isGo14;
     meta = with stdenv.lib; {
       description = "A global, versioned, peer-to-peer filesystem";
