From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunner-webrtc: 0.5.8 -> 0.5.9
Date: Sat, 02 Jan 2027 16:58:44 +0000
Message-ID: <610678.patch.baee0b12cf58@nixpkgs.nixlore.dev>
In-Reply-To: <610678@nixpkgs.nixlore.dev>
References: <610678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610678/commits/baee0b12cf58a63b5192c533503f89cbeea26117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c022c7d174dc7615a084200767432b009a5b3d3)
---
 pkgs/by-name/st/stunner-webrtc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stunner-webrtc/package.nix b/pkgs/by-name/st/stunner-webrtc/package.nix
index 8dc6ad9718a4..049528838579 100644
--- a/pkgs/by-name/st/stunner-webrtc/package.nix
+++ b/pkgs/by-name/st/stunner-webrtc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stunner";
-  version = "0.5.8";
+  version = "0.5.9";
 
   src = fetchFromGitHub {
     owner = "firefart";
     repo = "stunner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A/k43ZOk/JIpCHBI1ygFBjmbDWWmLMIzuDbM6+8FKdw=";
+    hash = "sha256-JFUk6CJHy5cMQMlT+oJdTbgqtAcXZ2QbDyHj7/SmHGY=";
   };
 
-  vendorHash = "sha256-cXvHNn4BbVVUVgy5IwCe/K1ISV8CyDilJrNYEK2QFU8=";
+  vendorHash = "sha256-ul6brV1e4YCVyfiIU+uWezNA8PH3+M6/dVjx5zPuTTo=";
 
   meta = {
     description = "Test and exploit STUN, TURN and TURN over TCP servers";
