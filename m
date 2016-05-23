From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godep: 60 -> 70
Date: Mon, 23 May 2016 13:01:19 +0000
Message-ID: <15641.patch.9d525bb01095@nixpkgs.nixlore.dev>
In-Reply-To: <15641@nixpkgs.nixlore.dev>
References: <15641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15641/commits/9d525bb0109517af9c48c507fa829dd2caf292d0
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 869651dcaf03..605a0cd373a3 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -4064,11 +4064,11 @@ let
   };
 
   godep = buildFromGitHub rec {
-    version = "60";
+    version = "70";
     rev    = "v${version}";
     owner  = "tools";
     repo   = "godep";
-    sha256 = "1v05185ikfcb3sz9ygcwm9x8la77i27ml1bg9fs6vvahjzyr0rif";
+    sha256 = "0xr2277nr7xbgc8lnz70r10z53aq1kww6wpi1bnsyrvn3wm7c36c";
   };
 
   color = buildFromGitHub {
