From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nmcli-hotspot: fix source hash
Date: Tue, 15 Dec 2026 10:59:35 +0000
Message-ID: <602723.patch.a7b66fe25aa7@nixpkgs.nixlore.dev>
In-Reply-To: <602723@nixpkgs.nixlore.dev>
References: <602723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602723/commits/a7b66fe25aa701ae59bc8080b9c38d7729e18d78
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215105935.HycgTxbbPJ3c2oqGUuNepz1ZWphHmP3rc_Y7VwAv2Tw@z>

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 460a429f7cb1..767aecf2c134 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "varchargvg";
     repo = "nmcli-hotspot";
     tag = finalAttrs.version;
-    hash = "sha256-ac6d54e9683e707f65d17b65e09932e6e12e97c0=";
+    hash = "sha256-6f0f79b35b1917821e07a15fc0b46608f9e509f3=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
