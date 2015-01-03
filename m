From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: syslog extension, fix git revision
Date: Sat, 03 Jan 2015 19:08:55 +0000
Message-ID: <5555.patch.9e766dcc6bd1@nixpkgs.nixlore.dev>
In-Reply-To: <5555@nixpkgs.nixlore.dev>
References: <5555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5555/commits/9e766dcc6bd1077b2dcb12e8a27700fd23b70d4a
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/default.nix b/pkgs/servers/http/nginx/default.nix
index 1d2887bcc210..5d6405f5fe78 100644
--- a/pkgs/servers/http/nginx/default.nix
+++ b/pkgs/servers/http/nginx/default.nix
@@ -33,8 +33,8 @@ let
   syslog-ext = fetchFromGitHub {
     owner = "yaoweibin";
     repo = "nginx_syslog_patch";
-    rev = "v0.25";
-    sha256 = "0734f884838wcjyrrddn8wzj834wid1zffrk093jrx18447cryxl";
+    rev = "3ca5ba65541637f74467038aa032e2586321d0cb";
+    sha256 = "0y8dxkx8m1jw4v5zsvw1gfah9vh3ryq0hfmrcbjzcmwp5b5lb1i8";
   };
 
   moreheaders-ext = fetchFromGitHub {
