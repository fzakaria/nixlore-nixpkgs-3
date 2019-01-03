From: "Falco Peijnenburg" <fpeijnenburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Wordpress: 4.9.1 -> 5.0.2
Date: Thu, 03 Jan 2019 09:53:04 +0000
Message-ID: <53290.patch.70114c606e6b@nixpkgs.nixlore.dev>
In-Reply-To: <53290@nixpkgs.nixlore.dev>
References: <53290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53290/commits/70114c606e6bdbf3f9caa36ccc8033b0d8ff95e1
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4dc18cb059f6c7092cb4f3818aaf53d44884cad4)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 57254713f4b0..3a721b733907 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 { fetchFromGitHub, lib } : fetchFromGitHub {
   owner = "WordPress";
   repo = "WordPress";
-  rev = "4.9.1";
-  sha256 = "0d931mv6wbgnc7f15nisnn5al0ffi19zya2iwdzw98s4klpaq955";
+  rev = "5.0.2";
+  sha256 = "1r8y62mdv6ji82hcn94gngi68mwilxh69gpx8r83k0cy08s99sln";
   meta = {
     homepage = https://wordpress.org;
     description = "WordPress is open source software you can use to create a beautiful website, blog, or app.";
