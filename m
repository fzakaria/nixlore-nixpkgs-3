From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pscale: 0.353.0 -> 0.367.0
Date: Sat, 28 Nov 2026 21:14:14 +0000
Message-ID: <594721.patch.4061afd1b8f7@nixpkgs.nixlore.dev>
In-Reply-To: <594721@nixpkgs.nixlore.dev>
References: <594721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594721/commits/4061afd1b8f7349cc1415d2bf4862baf99f5bb71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/pscale/package.nix b/pkgs/by-name/ps/pscale/package.nix
index a15e20d76706..c92818211edd 100644
--- a/pkgs/by-name/ps/pscale/package.nix
+++ b/pkgs/by-name/ps/pscale/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pscale";
-  version = "0.353.0";
+  version = "0.367.0";
 
   src = fetchFromGitHub {
     owner = "planetscale";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-l+C2OXfGABlMt0yVe02rFFNYNIVTQ+dmexNP/zWFMao=";
+    sha256 = "sha256-nQ/xMLDe7GCZSBVte8wbpo5onRb4GL5f3tm9+5RAtNk=";
   };
 
-  vendorHash = "sha256-w8gg1rZJ7sl/1kLA7App0h3bBKq+Ey4zgWTv2U7tzNs=";
+  vendorHash = "sha256-q/sllI0yxKVJF4CFEAmu5Ai5GhiZV8Mc9sNV5TvSBwk=";
 
   ldflags = [
     "-s"
