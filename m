From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routedns: 1.0.8 -> 1.1.12
Date: Mon, 21 Dec 2026 08:43:03 +0000
Message-ID: <605388.patch.ef23084dcdb3@nixpkgs.nixlore.dev>
In-Reply-To: <605388@nixpkgs.nixlore.dev>
References: <605388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605388/commits/ef23084dcdb33541f6da3262fb9bd907aecea49c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routedns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/routedns/package.nix b/pkgs/by-name/ro/routedns/package.nix
index 2679205404e9..cf2e42a5f930 100644
--- a/pkgs/by-name/ro/routedns/package.nix
+++ b/pkgs/by-name/ro/routedns/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "routedns";
-  version = "1.0.8";
+  version = "1.1.12";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "routedns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PWfbSZxmuMh/GHbbvJWzLNfGuhbsvY6QtMbjqMs0dIc=";
+    hash = "sha256-Prl94sWLC9sUKwTKfHy8Etb3HF0EMmRPzNcRGne9USo=";
   };
 
-  vendorHash = "sha256-9PDztN2uXQ8rPC8dEAk5CWirdlvhxi6wzr0dE6mtEcc=";
+  vendorHash = "sha256-kIYvXX8B8HngKNGGoyHmO1lTbtT0YAUitF6DDGn6QL4=";
 
   subPackages = [ "./cmd/routedns" ];
 
