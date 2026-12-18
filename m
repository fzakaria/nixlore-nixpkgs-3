From: "DiogoAlbq" <diogoalbq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ra: enable __structuredAttrs
Date: Fri, 18 Dec 2026 16:23:21 +0000
Message-ID: <604281.patch.72362bd046a4@nixpkgs.nixlore.dev>
In-Reply-To: <604281@nixpkgs.nixlore.dev>
References: <604281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604281/commits/72362bd046a4c98dc5c2a2684747ea56208c041f
X-GitHub-Login: DiogoAlbq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ra/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/ra/package.nix b/pkgs/by-name/ra/ra/package.nix
index e009e93ab309..816e6b3b72ab 100644
--- a/pkgs/by-name/ra/ra/package.nix
+++ b/pkgs/by-name/ra/ra/package.nix
@@ -19,6 +19,7 @@
 rustPlatform.buildRustPackage rec {
   pname = "ra";
   version = "0.1.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DiogoAlbq";
