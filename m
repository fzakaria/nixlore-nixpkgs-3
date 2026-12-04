From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshadinglanguage: 1.15.8.0 -> 1.16.2.0
Date: Fri, 04 Dec 2026 20:34:28 +0000
Message-ID: <597641.patch.5621fbad31b1@nixpkgs.nixlore.dev>
In-Reply-To: <597641@nixpkgs.nixlore.dev>
References: <597641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597641/commits/5621fbad31b16277e3130761e98af9aa732a5f49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshadinglanguage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 43d129d99e23..ebb2b1f2144e 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openshadinglanguage";
-  version = "1.15.8.0";
+  version = "1.16.2.0";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenShadingLanguage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+SJjrqcbtAlYbZQ4f0FnJ1rNlzRzmtWjJPzKxvx4g2c=";
+    hash = "sha256-AqMBqWh1cCE6FYjA+KGXEwus889qo8n3EfxlrgnNwbs=";
   };
 
   patches = [ ./libclang-no-shared.patch ];
