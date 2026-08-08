From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/86] dux-calendar: 2.2.1 -> 2.2.2
Date: Sat, 08 Aug 2026 19:58:34 +0000
Message-ID: <550583.patch.191b3f39c22a@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/191b3f39c22a74763c46ed8518f2aeb9d236d490
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-calendar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index e6fa3211ac8f..7138a447a7c8 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -11,7 +11,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.2.1";
+  version = "2.2.2";
 
   __structuredAttrs = true;
 
@@ -20,12 +20,12 @@ buildGo127Module (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-AEk8m1ohz6RUCKsi4ggbSIAE9oeX3u95lDczeKjLwhc=";
+    hash = "sha256-F+buZlmR6ajqagLafM4MB8eBD9SvzifUzC+V47kAmyc=";
   };
 
   modRoot = "core";
 
-  vendorHash = "sha256-N15SmKrJABfSvU4kfw9bhw7Jh9eQ9KafdHWxQ71wG6s=";
+  vendorHash = "sha256-wxK8zVF97MeVIcx7DeB4f/q7dkxiA7LrTeWaadUyGxM=";
 
   subPackages = [ "cmd/dcal" ];
 
