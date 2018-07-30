From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fixup! lua*Packages.cqueues: init at 20171014
Date: Mon, 30 Jul 2018 17:06:39 +0000
Message-ID: <44235.patch.05df84715085@nixpkgs.nixlore.dev>
In-Reply-To: <44235@nixpkgs.nixlore.dev>
References: <44235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44235/commits/05df8471508538af01625f67ecc1bf467eeb6f2b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 073174954d3d..3c9e8ba481b2 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -77,7 +77,7 @@ let
     version = "20171014";
 
     src = fetchurl {
-      url = "http://www.25thandclement.com/~william/projects/releases/${name}.tgz";
+      url = "https://www.25thandclement.com/~william/projects/releases/${name}.tgz";
       sha256 = "1dabhpn6r0hlln8vx9hxm34pfcm46qzgpb2apmziwg5z51fi4ksb";
     };
 
