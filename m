From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.skim: 0.32.0 -> 0.33.0
Date: Wed, 30 Dec 2026 00:33:37 +0000
Message-ID: <609216.patch.0a7b07497e8c@nixpkgs.nixlore.dev>
In-Reply-To: <609216@nixpkgs.nixlore.dev>
References: <609216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609216/commits/0a7b07497e8c5ed579397d96e3c633cb66bb341f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/skim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/skim/package.nix b/pkgs/by-name/nu/nushell/plugins/skim/package.nix
index c936cbd77ff6..b6f2c86907b1 100644
--- a/pkgs/by-name/nu/nushell/plugins/skim/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/skim/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_skim";
-  version = "0.32.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "idanarye";
     repo = "nu_plugin_skim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FYA34MmRW5UyhwHe3ODkMtGTrTTZhYdI1jAHvGmWPQw=";
+    hash = "sha256-9CrHJh9MbR0QVkHQYLqTQoekxJsKs8BYr65vDIBapuk=";
   };
 
-  cargoHash = "sha256-bC87fTJXiz7avteNS83iITXgNsx453zhNpPj4ANYvbM=";
+  cargoHash = "sha256-4wBKW5u0QEvZbLrh1bJuyC/CDnMyZ9gDaVRMPpuQhCs=";
 
   nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
