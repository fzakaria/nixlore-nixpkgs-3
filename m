From: "Tyson Whitehead" <twhitehead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninja: Ninja issue 1510 patch source update to ninja upstream
Date: Thu, 19 Mar 2020 16:07:04 +0000
Message-ID: <82946.patch.9fc8ae4aaed0@nixpkgs.nixlore.dev>
In-Reply-To: <82946@nixpkgs.nixlore.dev>
References: <82946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82946/commits/9fc8ae4aaed01b53bfc27ceb9060553b1b5e1969
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/ninja/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
index 7001510d52d6..58124fa6b87c 100644
--- a/pkgs/development/tools/build-managers/ninja/default.nix
+++ b/pkgs/development/tools/build-managers/ninja/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     #
     (fetchpatch {
       name = "fix-issue-1510.patch";
-      url = https://github.com/makepost/ninja/commit/567815df38a2ff54ad7478a90bd75c91e434236a.patch;
+      url = https://github.com/ninja-build/ninja/commit/567815df38a2ff54ad7478a90bd75c91e434236a.patch;
       sha256 = "0zd0xyi7h2066nw1dsk76c7yf71b0f7v4p5nljda7jxi01vpdh69";
     })
   ];
