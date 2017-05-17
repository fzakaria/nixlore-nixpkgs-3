From: "lufia" <lufia@lufia.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] google-app-engine-go-sdk: add lufia as maintainer
Date: Wed, 17 May 2017 12:12:20 +0000
Message-ID: <25856.patch.c8442a4d58ae@nixpkgs.nixlore.dev>
In-Reply-To: <25856@nixpkgs.nixlore.dev>
References: <25856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25856/commits/c8442a4d58ae770defa5e75e4d60097dcb270cb0
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/google-app-engine-go-sdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
index 38b18eb6e477..b95906d20027 100644
--- a/pkgs/development/tools/google-app-engine-go-sdk/default.nix
+++ b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation rec {
     homepage = "https://cloud.google.com/appengine/docs/go/";
     license = licenses.asl20;
     platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [ lufia ];
   };
 }
