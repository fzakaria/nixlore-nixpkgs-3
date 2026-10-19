From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 12.20.1 -> 11.119.3
Date: Mon, 19 Oct 2026 20:57:49 +0000
Message-ID: <576119.patch.1868f86a7b97@nixpkgs.nixlore.dev>
In-Reply-To: <576119@nixpkgs.nixlore.dev>
References: <576119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576119/commits/1868f86a7b9749bc9a5c7134b031b69b3718cc55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index 11bb67760bec..34f38059c017 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "postman";
-  version = "12.20.1";
+  version = "11.119.3";
   src =
     let
       selectSystem =
@@ -25,9 +25,9 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-OmZDcsLxDzFg6k+6LKKGGL2wKXFw2Ak7ftoGcQ60osA=";
-        aarch64-linux = "sha256-0nLRlduJH4uygVIk98GH6PHY+NO0Hi21ES/6lxQxOsI=";
-        x86_64-linux = "sha256-azqnz3sTdxzDrycYAtpmgLxadEmHD2yrY0GufbcjbL8=";
+        aarch64-darwin = "sha256-TuyUpCmTNnwd0qDzrOj6QxgAIdf7wYXv4HehYCiucqk=";
+        aarch64-linux = "sha256-tsgvRtDqJmRIuQAQ3RukeJlTknTVZ0HSj17LfTXHZ0I=";
+        x86_64-linux = "sha256-KIq+yyPo1AJ/jGO5vzpfDBDVUH9q+9/flnfMhtGPE0Y=";
       };
     };
 
