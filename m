From: "Eric Bailey" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renderizer: use Go's platforms
Date: Wed, 22 Jan 2020 21:25:19 +0000
Message-ID: <78326.patch.3baf136be714@nixpkgs.nixlore.dev>
In-Reply-To: <78326@nixpkgs.nixlore.dev>
References: <78326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78326/commits/3baf136be7141d3ee6348132f8e50649b8e9a678
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 pkgs/development/tools/renderizer/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/renderizer/default.nix b/pkgs/development/tools/renderizer/default.nix
index 8ee104be436f..f33cad8da7a2 100644
--- a/pkgs/development/tools/renderizer/default.nix
+++ b/pkgs/development/tools/renderizer/default.nix
@@ -18,6 +18,5 @@ buildGoModule rec {
     inherit (src.meta) homepage;
     license = licenses.gpl3;
     maintainers = with maintainers; [ yurrriq ];
-    platforms = platforms.unix;
   };
 }
