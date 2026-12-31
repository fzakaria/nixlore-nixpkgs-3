From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunner-webrtc: 0.5.8 -> 0.5.9
Date: Thu, 31 Dec 2026 13:24:26 +0000
Message-ID: <609826.patch.2c022c7d174d@nixpkgs.nixlore.dev>
In-Reply-To: <609826@nixpkgs.nixlore.dev>
References: <609826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609826/commits/2c022c7d174dc7615a084200767432b009a5b3d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
