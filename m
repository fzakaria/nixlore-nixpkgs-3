From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nmcli-hotspot: fix AP interface setup and profile sync
Date: Tue, 15 Dec 2026 10:59:33 +0000
Message-ID: <602723.patch.6f0f79b35b19@nixpkgs.nixlore.dev>
In-Reply-To: <602723@nixpkgs.nixlore.dev>
References: <602723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602723/commits/6f0f79b35b1917821e07a15fc0b46608f9e509f3
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215105933.d76aw2DGKpGN4oD1yozieUrVFO6UFUv-RMijZrhQeBg@z>

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 22457d5eb321..460a429f7cb1 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "varchargvg";
     repo = "nmcli-hotspot";
     tag = finalAttrs.version;
-    hash = "sha256-rI2KqVd00b/4ulDftXNaNmRBz3GJSmv5tgAnXLdQw7s=";
+    hash = "sha256-ac6d54e9683e707f65d17b65e09932e6e12e97c0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
