From: "wooosh" <wooosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cetch: refactor commit hash to version
Date: Wed, 16 Oct 2019 21:16:18 +0000
Message-ID: <71265.patch.ee11fd7abaa1@nixpkgs.nixlore.dev>
In-Reply-To: <71265@nixpkgs.nixlore.dev>
References: <71265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71265/commits/ee11fd7abaa13b4879d119a4fd0fd1b17f087514
X-GitHub-Login: wooosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cetch/default.nix b/pkgs/tools/misc/cetch/default.nix
index 95305f7735cd..74ba170bdb52 100644
--- a/pkgs/tools/misc/cetch/default.nix
+++ b/pkgs/tools/misc/cetch/default.nix
@@ -4,7 +4,7 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "cetch";
-  version = "071796fab4850034f1f45e687021d7ff05d8302a";
+  version = "v1.0";
 
   src = fetchFromGitHub {
     owner = "wooosh";
