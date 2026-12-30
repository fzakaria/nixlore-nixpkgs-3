From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doggo: 1.5.0 -> 1.5.1
Date: Wed, 30 Dec 2026 09:24:46 +0000
Message-ID: <609353.patch.bc51caee5461@nixpkgs.nixlore.dev>
In-Reply-To: <609353@nixpkgs.nixlore.dev>
References: <609353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609353/commits/bc51caee546111714c3dc856f3383f4159c9ca71
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mr-karan/doggo/compare/v1.5.0...v1.5.1
---
 pkgs/by-name/do/doggo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doggo/package.nix b/pkgs/by-name/do/doggo/package.nix
index 9927cb7cfd87..65ff15cfc098 100644
--- a/pkgs/by-name/do/doggo/package.nix
+++ b/pkgs/by-name/do/doggo/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "doggo";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "mr-karan";
     repo = "doggo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Q506BB6kaT8YvXtetYLr0msPx47sgD1GZ2WkLf33Koo=";
+    hash = "sha256-yzMQYMuQ2wescfjaZk0Ft4V0GoYbHxpT/FBZXyRkbPE=";
   };
 
   vendorHash = "sha256-L1TNirp8cecWk8xpqG2n05/a9QHcdE0XqbuVn/VeLts=";
