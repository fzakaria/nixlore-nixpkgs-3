From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonoscli: 0.3.6 -> 0.4.4
Date: Sat, 12 Dec 2026 05:43:01 +0000
Message-ID: <601172.patch.3655623edb43@nixpkgs.nixlore.dev>
In-Reply-To: <601172@nixpkgs.nixlore.dev>
References: <601172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601172/commits/3655623edb4399c2d316d76c2092512fc08ce1aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonoscli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonoscli/package.nix b/pkgs/by-name/so/sonoscli/package.nix
index 251c0c3b316e..fb80f594d539 100644
--- a/pkgs/by-name/so/sonoscli/package.nix
+++ b/pkgs/by-name/so/sonoscli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sonoscli";
-  version = "0.3.6";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "steipete";
     repo = "sonoscli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bs4I2oniIiXX4tAOKp5wszqNmxhylSVAx7PJW8CI2us=";
+    hash = "sha256-acJoMTT5wzDWUtmMP2XiYQiJip4dzg90Rj4BAVVsL7g=";
   };
 
   vendorHash = "sha256-3Ei1hS9iW134frWdbvHN1rNsN3i1NiX1aydomdxeQUo=";
