From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots_0_20: 0.20.2 -> 0.20.3
Date: Tue, 15 Dec 2026 12:54:06 +0000
Message-ID: <602759.patch.88607ce230f6@nixpkgs.nixlore.dev>
In-Reply-To: <602759@nixpkgs.nixlore.dev>
References: <602759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602759/commits/88607ce230f688d00430df0fa95d7dc06d3bf363
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/0.20.3
(cherry picked from commit 4c212b3e58f44f61c31a6911e8debab7889296dd)
---
 pkgs/development/libraries/wlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 7d30d6bff813..2b21fecc755f 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -168,7 +168,7 @@ in
   };
 
   wlroots_0_20 = generic {
-    version = "0.20.2";
-    hash = "sha256-VdYymvzYp6/R255AK20j4xTd+JbCZgNiRfgeRJD+UZY=";
+    version = "0.20.3";
+    hash = "sha256-MVrcintehUP69AwgO+5kX2foA2fxFcCEFyMVXETCawU=";
   };
 }
