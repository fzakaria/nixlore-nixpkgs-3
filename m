From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updatecli: 0.126.0 -> 0.127.0
Date: Thu, 31 Dec 2026 10:27:02 +0000
Message-ID: <609774.patch.88822b920462@nixpkgs.nixlore.dev>
In-Reply-To: <609774@nixpkgs.nixlore.dev>
References: <609774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609774/commits/88822b920462cac7dd5bfa83206b5e4b7e0b7abe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updatecli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index 9f594647c0df..5cbe8c51fc76 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -12,17 +12,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "updatecli";
-  version = "0.126.0";
+  version = "0.127.0";
 
   src = fetchFromGitHub {
     owner = "updatecli";
     repo = "updatecli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U+ud63358XF0tPI4mJE6MknFrJzDK9M7DPmgySrkkOM=";
+    hash = "sha256-wajUANmO5WTJjjyES+ZSLdIk4/86Dc6LLa0QJs9rxOw=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-h5CIJXYhHOKJRzKIR1oE8m9m9C8NevkQDxjnZJ5nHaI=";
+  vendorHash = "sha256-qZylZ1VmORKb/+FBa7svsU1O95zvN71JfE+7CyeDB9o=";
 
   # tests require network access
   doCheck = false;
