From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] dcp: 0.27.5 -> 0.28.0
Date: Tue, 29 Dec 2026 20:23:57 +0000
Message-ID: <609091.patch.7e5f557c221f@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/7e5f557c221f2da3468d025d6332a732acbdc79f
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
index d521a1c3d8a9..6a6ce0af0a8f 100644
--- a/pkgs/by-name/dc/dcp/package.nix
+++ b/pkgs/by-name/dc/dcp/package.nix
@@ -15,16 +15,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcp";
-  version = "0.27.5";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "dcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ppAiDrX5XNj2tmvKcDKQsG+Lt6fFW0BE65gJRmDZucg=";
+    hash = "sha256-Woiz4qdxpURws7UvRWej5VaAHDmHgEYIBQCFzr+Ggls=";
   };
 
-  vendorHash = "sha256-Aq7yj3CJ9OiyEi7rEHWpOn9nkshcWrCMASzt5a2lvsI=";
+  vendorHash = "sha256-TdMq0wLBJCjfv2ov/cl2ZIViPNIbmMLxbenR5ULpSUE=";
 
   # This is required so we:
   # - Delete an inconsistent vendor directory from upstream
