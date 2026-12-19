From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] alt-ergo-free: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:44 +0000
Message-ID: <604836.patch.48911ab65ec4@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/48911ab65ec4fd7d34a09c482269ca3f62a4c130
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225244.R3lOaYlt5IJTrDqRaJAAvERfcGiBujf95NH8jL_gJWk@z>

---
 pkgs/by-name/al/alt-ergo-free/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alt-ergo-free/package.nix b/pkgs/by-name/al/alt-ergo-free/package.nix
index 0d55721223af..b4f3a355a939 100644
--- a/pkgs/by-name/al/alt-ergo-free/package.nix
+++ b/pkgs/by-name/al/alt-ergo-free/package.nix
@@ -31,6 +31,8 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     seq
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "High-performance theorem prover and SMT solver";
     homepage = "https://alt-ergo.ocamlpro.com/";
