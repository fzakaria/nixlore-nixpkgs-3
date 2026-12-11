From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mir: 2.31.0 -> 2.32.0
Date: Fri, 11 Dec 2026 22:24:03 +0000
Message-ID: <601059.patch.9dc79491456a@nixpkgs.nixlore.dev>
In-Reply-To: <601059@nixpkgs.nixlore.dev>
References: <601059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601059/commits/9dc79491456aa75d62765937a033af0e5f79cd7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/servers/mir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 051ae7a0ddcf..32a54be7964b 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.31.0";
-    hash = "sha256-cBKKTu3Z6/SvE1TAcEHuLdSP9v43sw4v2YQlmFBSwPI=";
+    version = "2.32.0";
+    hash = "sha256-gIv45bw1UmrmNTMHZCf13skZT2ucp/fyyzSyEKFIGgo=";
     cargoHash = "sha256-w4KLBUJBfdNn0zN9bPBM/rCIsK+ofzlCR/C/uYfZU3E=";
   };
 
