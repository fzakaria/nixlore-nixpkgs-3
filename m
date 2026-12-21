From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.jump-to-char: 0-unstable-2026-09-01 -> 0-unstable-2026-12-19
Date: Mon, 21 Dec 2026 09:28:33 +0000
Message-ID: <605399.patch.2f1c580cd7f6@nixpkgs.nixlore.dev>
In-Reply-To: <605399@nixpkgs.nixlore.dev>
References: <605399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605399/commits/2f1c580cd7f6c4d6e422fa980982e5b963053df0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/4dc7f1b6458c2578f4494f10d468c68c1082214f...67cefda7b8084fccc4ae13a1c0dc8c797aecfd94
---
 pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix b/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix
index ea939fbd95e7..262161a79e3a 100644
--- a/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "jump-to-char.yazi";
-  version = "0-unstable-2026-09-01";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "4dc7f1b6458c2578f4494f10d468c68c1082214f";
-    hash = "sha256-BSAOkL4H4LVMbTRFv4kzGGRpLgtKkfNTEsDH2EQ219Q=";
+    rev = "67cefda7b8084fccc4ae13a1c0dc8c797aecfd94";
+    hash = "sha256-WYRPfkh0KQJ8Syew2OgF5nJtFs2Fa3jtXimrtcK6MjE=";
   };
 
   meta = {
