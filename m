From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ossia-score: 3.9.0 -> 3.9.1
Date: Mon, 14 Dec 2026 20:19:15 +0000
Message-ID: <602464.patch.e7ca59d70144@nixpkgs.nixlore.dev>
In-Reply-To: <602464@nixpkgs.nixlore.dev>
References: <602464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602464/commits/e7ca59d70144e1cfd9f7f438339dabbc24ce361b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214201915.jfBYu3PBg_FAQ6BbTbLVIfQvOskUaZN21EwKCfKdXSM@z>

---
 pkgs/by-name/os/ossia-score/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
index 3eb2d6c98502..95e02283edd2 100644
--- a/pkgs/by-name/os/ossia-score/package.nix
+++ b/pkgs/by-name/os/ossia-score/package.nix
@@ -44,13 +44,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "ossia-score";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     owner = "ossia";
     repo = "score";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IDJDDiuplJx/Vr4UOy4h3JqUrXd64eI3IBKYUnXWBgs=";
+    hash = "sha256-Hf4MLamCBjt+XXvr8hGiIMKdtExQQRPH6pR01UfVzqw=";
     fetchSubmodules = true;
   };
 
