From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biscuit-cli: 0.6.0 -> 0.7.1
Date: Mon, 14 Dec 2026 06:37:33 +0000
Message-ID: <602216.patch.b092d3d16f99@nixpkgs.nixlore.dev>
In-Reply-To: <602216@nixpkgs.nixlore.dev>
References: <602216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602216/commits/b092d3d16f99f46dbe285c6d13a73e949e26e66d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biscuit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biscuit-cli/package.nix b/pkgs/by-name/bi/biscuit-cli/package.nix
index f348b027fff4..0235f771980a 100644
--- a/pkgs/by-name/bi/biscuit-cli/package.nix
+++ b/pkgs/by-name/bi/biscuit-cli/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biscuit-cli";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "eclipse-biscuit";
     repo = "biscuit-cli";
     tag = finalAttrs.version;
-    sha256 = "sha256-s4Y4MhM79Z+4VxB03+56OqRQJaSHj2VQEJcL6CsT+2k=";
+    sha256 = "sha256-66aeSWH2z8Cg1csSjhWel7CdcWBOfDN36zffydO9sdQ=";
   };
 
-  cargoHash = "sha256-OG8/9CxOTCYXwyavdaXvak8GbCOMvelcsSJVkEgdMdI=";
+  cargoHash = "sha256-g9E8dKHLNeqNkvMuT/Gz5s1LAMpkLw+JbIUQNpvgfw8=";
 
   passthru = {
     updateScript = nix-update-script { };
