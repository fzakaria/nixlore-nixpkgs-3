From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.94.2 -> 1.94.3
Date: Mon, 21 Dec 2026 20:19:20 +0000
Message-ID: <605691.patch.b25809540dd4@nixpkgs.nixlore.dev>
In-Reply-To: <605691@nixpkgs.nixlore.dev>
References: <605691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605691/commits/b25809540dd4a05b3ad6652dc12eaee734b2de3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index ddcb3ba782ad..1d940fca4093 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.94.2";
+  version = "1.94.3";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RMIHM5wBIfjaddufVC3oizjRvrDH+2uvineRKwzZJ0w=";
+    hash = "sha256-WX1S8sN5H0wkHHGEv3kCF6i/ek521IOciT+/iTOy6PY=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
