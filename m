From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx-modules: remove unused fetchpatch
Date: Sun, 17 Sep 2017 11:27:37 +0000
Message-ID: <29494.patch.70eb31c85328@nixpkgs.nixlore.dev>
In-Reply-To: <29494@nixpkgs.nixlore.dev>
References: <29494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29494/commits/70eb31c853286aa8cac37aa006a991da0623d2b6
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 74187dcac554..cf6cc8d69910 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, fetchpatch, pkgs }:
+{ fetchFromGitHub, pkgs }:
 
 {
   brotli = {
