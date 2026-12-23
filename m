From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immudb: 1.12.3 -> 1.12.5
Date: Wed, 23 Dec 2026 15:15:36 +0000
Message-ID: <606510.patch.3cb8dba17c6c@nixpkgs.nixlore.dev>
In-Reply-To: <606510@nixpkgs.nixlore.dev>
References: <606510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606510/commits/3cb8dba17c6cdecc91da3054391b5c88208afbb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immudb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immudb/package.nix b/pkgs/by-name/im/immudb/package.nix
index 198a378d637f..4742111f4938 100644
--- a/pkgs/by-name/im/immudb/package.nix
+++ b/pkgs/by-name/im/immudb/package.nix
@@ -15,13 +15,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "immudb";
-  version = "1.12.3";
+  version = "1.12.5";
 
   src = fetchFromGitHub {
     owner = "codenotary";
     repo = "immudb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vq3bbTfJDrceLpzwAy1GaSwqT3gr1rkm5UYytsznzeo=";
+    hash = "sha256-POhyaELy1WVCATae7R9FgL8YmJK4bsBHinP83T3bdmE=";
   };
 
   postPatch = ''
