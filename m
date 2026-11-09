From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] nori: update to 0.8.1
Date: Mon, 09 Nov 2026 19:16:56 +0000
Message-ID: <585652.patch.79a822635b4a@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/79a822635b4a7ae4677b5893cdee22179ef2825c
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191656.SDw86zVfiTTMmlIkhWcJ14LP3DwRTlUUwcf7k4gqVbQ@z>

---
 pkgs/by-name/no/nori/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
index 71e467c35197..4f60869710a9 100644
--- a/pkgs/by-name/no/nori/package.nix
+++ b/pkgs/by-name/no/nori/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "nori";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchurl {
     url = "https://github.com/norifm/nori/releases/download/v${finalAttrs.version}/nori-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-6Es8SDpk3tMDTUZIvzwhnNi4CdH+atMxYi08DnJrv+4=";
+    hash = "sha256-WpC6EKM66bPO0cXnCsyBFDvJWYu0h1mj2ngjjZCrmwg=";
   };
 
   # Nori's sign-in window uses the host WebKitGTK; it is intentionally not
