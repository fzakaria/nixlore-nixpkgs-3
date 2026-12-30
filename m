From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slumber: 5.4.4 -> 5.4.5
Date: Wed, 30 Dec 2026 16:51:26 +0000
Message-ID: <609497.patch.e7f8c1f913d3@nixpkgs.nixlore.dev>
In-Reply-To: <609497@nixpkgs.nixlore.dev>
References: <609497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609497/commits/e7f8c1f913d302d2c173cc129120ba0cd49cebfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slumber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slumber/package.nix b/pkgs/by-name/sl/slumber/package.nix
index bbb3bffefba6..315678935580 100644
--- a/pkgs/by-name/sl/slumber/package.nix
+++ b/pkgs/by-name/sl/slumber/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slumber";
-  version = "5.4.4";
+  version = "5.4.5";
 
   src = fetchFromGitHub {
     owner = "LucasPickering";
     repo = "slumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hx2JHuQ8CPWSgQ8yPUs+CymCmWnl2H2FyLwuo/m9xv0=";
+    hash = "sha256-pz1/NBcowDcuhX7O2gYZEHdvBlh17vJ4VrzORI1v3uQ=";
   };
 
-  cargoHash = "sha256-9iA60MSiKMojmPppyyuLV1UVHM76teygOY3fxwMIkrg=";
+  cargoHash = "sha256-d4DZKNdz8yaEZr5/QXOijmpp7AIsnwg36fwPJjYAnx4=";
 
   nativeBuildInputs = [ pkg-config ];
 
