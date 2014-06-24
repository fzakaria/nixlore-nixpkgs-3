From: "Louis Bettens" <louis@bettens.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] change license of Steam Locomotive: now we know it's free
Date: Tue, 24 Jun 2014 14:16:56 +0000
Message-ID: <3072.patch.c6f121408bf1@nixpkgs.nixlore.dev>
In-Reply-To: <3072@nixpkgs.nixlore.dev>
References: <3072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3072/commits/c6f121408bf1f8438f101429de687852b8bc9bab
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we have enough free software
At our call, hackers, at our call,
We'll kick out those dirty licenses
Ever more, hackers, ever more.
---
 pkgs/tools/misc/sl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sl/default.nix b/pkgs/tools/misc/sl/default.nix
index 14cc6c4260f7..52745265dd13 100644
--- a/pkgs/tools/misc/sl/default.nix
+++ b/pkgs/tools/misc/sl/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = http://www.tkl.iis.u-tokyo.ac.jp/~toyoda/index_e.html;
-    license = "unfree"; # I couldn't find its license, only a copyright.
+    license = "free-other";
     description = "Steam Locomotive runs across your terminal when you type 'sl'";
     platforms = with stdenv.lib.platforms; linux;
   };
