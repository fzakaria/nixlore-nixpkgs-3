From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livebook: 0.19.12 -> 0.19.13
Date: Sun, 20 Dec 2026 15:32:21 +0000
Message-ID: <605091.patch.885b51a73e68@nixpkgs.nixlore.dev>
In-Reply-To: <605091@nixpkgs.nixlore.dev>
References: <605091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605091/commits/885b51a73e68f55b13fb6ffb7311803bda4d1438
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85f1312133720493731ffa905de36b1aef38d641)
---
 pkgs/development/beam-modules/livebook/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index da5c4b1fb5f3..86e23857f519 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -15,7 +15,7 @@
 
 beamPackages.mixRelease (finalAttrs: {
   pname = "livebook";
-  version = "0.19.12";
+  version = "0.19.13";
 
   buildInputs = [ beamPackages.erlang ];
 
@@ -29,7 +29,7 @@ beamPackages.mixRelease (finalAttrs: {
     owner = "livebook-dev";
     repo = "livebook";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GyLimDwl9Sy6IzMoSJTTdzg+VvtWlwLCoqZTmc1fgZc=";
+    hash = "sha256-Eet1oyflgcmINIOlfyxm5OPJReGG0FFc5nAfR0MlL2U=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
