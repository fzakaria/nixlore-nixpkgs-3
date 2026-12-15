From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle: 1.6.2 -> 1.6.3
Date: Tue, 15 Dec 2026 21:00:55 +0000
Message-ID: <602953.patch.216385f2c7c1@nixpkgs.nixlore.dev>
In-Reply-To: <602953@nixpkgs.nixlore.dev>
References: <602953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602953/commits/216385f2c7c10a4fb1a8fb83e312b006a5cda916
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215210055._jEMKE_Rn7zeyIVY0NlH6fy5jrhg3Uw_ezyajfNZBb0@z>

Diff: https://github.com/bgpkit/monocle/compare/v1.6.2...v1.6.3

Changelog: https://github.com/bgpkit/monocle/releases/tag/v1.6.3
---
 pkgs/by-name/mo/monocle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 27bbd077d269..560260a58f93 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rib6T4zonSwzOaDfSP6TQaSOmkr2Tr2HzB5ystf2D8E=";
+    hash = "sha256-wdm2nHT0fP3av0U3g4wEUccN/1AyCJavE56AZZcBa2I=";
   };
 
-  cargoHash = "sha256-LWVFzIx28kE805DOU8U8qrGJsqN40PUfRqm6umR9Wbs=";
+  cargoHash = "sha256-6Va3wsWQ2QDxvWxb/XDNwQ+DscM2KWMsh8RL+Xluco0=";
 
   env = {
     AWS_LC_SYS_USE_SYSTEM = true;
