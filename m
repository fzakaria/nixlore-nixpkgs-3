From: =?utf-8?b?TWlsYW4gUMOkc3NsZXIgKHdvcmsp?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud: v1.11.0 -> v1.12.0
Date: Fri, 21 Jun 2019 12:48:42 +0000
Message-ID: <63615.patch.8618abbb0ad8@nixpkgs.nixlore.dev>
In-Reply-To: <63615@nixpkgs.nixlore.dev>
References: <63615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63615/commits/8618abbb0ad89a89f699505dd8c0655ae2f41142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/hcloud/default.nix b/pkgs/development/tools/hcloud/default.nix
index fd05e12b4d55..5b1deec735b4 100644
--- a/pkgs/development/tools/hcloud/default.nix
+++ b/pkgs/development/tools/hcloud/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "hcloud-${version}";
-  version = "1.11.0";
+  version = "1.12.0";
   
   goPackagePath = "github.com/hetznercloud/cli";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner = "hetznercloud";
     repo = "cli";
     rev = "v${version}";
-    sha256 = "0iknw14728l2mynrvb3fiqm7y893ppp22gbb3mppi6iy3as94f1f";
+    sha256 = "100z5ibc6khp2f86cx9n1wnww235y86aik7sbmyp0cniafqnp48j";
   };
 
   goDeps = ./deps.nix;
