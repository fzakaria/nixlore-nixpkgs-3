From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nmcli-hotspot: fix AP interface setup and profile sync
Date: Tue, 15 Dec 2026 10:59:36 +0000
Message-ID: <602723.patch.b4901f8ee405@nixpkgs.nixlore.dev>
In-Reply-To: <602723@nixpkgs.nixlore.dev>
References: <602723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602723/commits/b4901f8ee4057b222d03a9b275536abf788e6fe1
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215105936.VWnBUJxHe396rUqlv9A7urIhpim3d1MT6HGLrevoHAM@z>

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 767aecf2c134..6901cb0a4d0f 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "varchargvg";
     repo = "nmcli-hotspot";
-    tag = finalAttrs.version;
-    hash = "sha256-6f0f79b35b1917821e07a15fc0b46608f9e509f3=";
+    rev = "6f0f79b35b1917821e07a15fc0b46608f9e509f3";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
