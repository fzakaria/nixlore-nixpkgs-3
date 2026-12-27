From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] do-agent: 3.18.17 -> 3.18.18
Date: Sun, 27 Dec 2026 19:42:31 +0000
Message-ID: <608188.patch.4fdb50370af4@nixpkgs.nixlore.dev>
In-Reply-To: <608188@nixpkgs.nixlore.dev>
References: <608188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608188/commits/4fdb50370af4a1f9920e4e0486addcb2de3975af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 627b426715a68c8fcd2ee5390f9a9130bd4542c8)
---
 pkgs/by-name/do/do-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/do-agent/package.nix b/pkgs/by-name/do/do-agent/package.nix
index b56a70056b58..950fff649d78 100644
--- a/pkgs/by-name/do/do-agent/package.nix
+++ b/pkgs/by-name/do/do-agent/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "do-agent";
-  version = "3.18.17";
+  version = "3.18.18";
 
   src = fetchFromGitHub {
     owner = "digitalocean";
     repo = "do-agent";
     tag = finalAttrs.version;
-    sha256 = "sha256-P+AirJUMmCIitsHyGbAD8KK4ab/Vk7c8xZG1FhgUDPE=";
+    sha256 = "sha256-UsEktFMoGN2Draf6/tG6fCyGY1adzyK3eos4607FE0o=";
   };
 
   ldflags = [
