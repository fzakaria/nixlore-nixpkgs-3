From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wiki-js_3: 3.6.1 -> 3.10.1
Date: Fri, 18 Dec 2026 23:02:36 +0000
Message-ID: <604439.patch.3e8ff2230ef6@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/3e8ff2230ef6634796b0e2154b4ee3d8c75b6f92
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js_3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiki-js_3/package.nix b/pkgs/by-name/wi/wiki-js_3/package.nix
index c06fdf246538..b7ba58e0b926 100644
--- a/pkgs/by-name/wi/wiki-js_3/package.nix
+++ b/pkgs/by-name/wi/wiki-js_3/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-frontend";
     sourceRoot = "${finalAttrs.src.name}/frontend";
-    npmDepsHash = "sha256-FhgnfLV+OIs1ARt6lBfWjw5bmJjddYg2GoKHo/6WGYs=";
+    npmDepsHash = "sha256-itLBF0FPPeF3URo36UHBqPJ0iJ4tRT6T3Ebr7awEvNA=";
 
     dontNpmInstall = true;
 
