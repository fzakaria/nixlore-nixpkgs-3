From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] fishPlugins.nvm: 2.2.18 -> 3.0.0
Date: Thu, 26 Nov 2026 14:40:36 +0000
Message-ID: <593662.patch.ea6e0d7a38c3@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/ea6e0d7a38c31ae6c5f0b06f26746261e92f2029
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144036.M7xpHwp4IfyTbuL25g72wdfh8MZMdhhWPf2nEEuuMEk@z>

---
 pkgs/shells/fish/plugins/nvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
index f93482bd6a6a..930d3570df3e 100644
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -5,12 +5,12 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "nvm";
-  version = "2.2.18";
+  version = "3.0.0";
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "nvm.fish";
     tag = finalAttrs.version;
-    hash = "sha256-u3qhoYBDZ0zBHbD+arDxLMM8XoLQlNI+S84wnM3nDzg=";
+    hash = "sha256-LyIsLe/NFsVb8rH7NpHqweuqO6QZDmS5I/AYRy7tXPs=";
   };
 
   meta = {
