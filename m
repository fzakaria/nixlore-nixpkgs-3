From: "zrbx9803" <zrbx9803@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm: 0.9.5 -> 0.9.7
Date: Tue, 29 Dec 2026 07:45:26 +0000
Message-ID: <608836.patch.6fb8f65a50e7@nixpkgs.nixlore.dev>
In-Reply-To: <608836@nixpkgs.nixlore.dev>
References: <608836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608836/commits/6fb8f65a50e7b15fbd54ca242e5132e64afb8721
X-GitHub-Login: zrbx9803
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index d44cb84e36fd..956bbef1fb78 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "omniwm";
-  version = "0.9.5";
+  version = "0.9.7";
 
   src = fetchurl {
     url = "https://github.com/OmniNull/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
-    hash = "sha256-f7HbyJ6BhFk+6u7UY2YZU7uaQ2Gq/Kvq+9B3i5IZJC4=";
+    hash = "sha256-EzzOEka6YlP/NpgUCiP9Hvt9tIA2FyQTb8kyjh3eeAg=";
   };
 
   sourceRoot = "OmniWM.app";
