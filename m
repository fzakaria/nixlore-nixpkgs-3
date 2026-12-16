From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfpool: 1.9.0 -> 1.10.0
Date: Wed, 16 Dec 2026 16:19:13 +0000
Message-ID: <603253.patch.684c971d419c@nixpkgs.nixlore.dev>
In-Reply-To: <603253@nixpkgs.nixlore.dev>
References: <603253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603253/commits/684c971d419cef74da8064c0b78b5a05c2ee7fff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfpool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 478f51c5d386..78b6e3ec8a0d 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -20,18 +20,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfpool-cli";
-  version = "1.9.0";
+  version = "1.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "solana-foundation";
     repo = "surfpool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SQcEgvs/IOwlFLQ3nu0Dq9DHVZP/4/U8YgBN8RM7Evg=";
+    hash = "sha256-xjA4iQl5jD6Y6vc5tz3ZcHAy0qeMxJ0DJtSGdkBwdAE=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-63B2QnKQkGVZO3Yv7Or560osegyg1Ofrw8eQjANgwTA=";
+  cargoHash = "sha256-EYZszK14oFiwfewk1xPWQnEvgS6p3v6YAL0t+HA4v/w=";
 
   env = {
     RUSTFLAGS = "-Aunused";
