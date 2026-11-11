From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: 1.21.2 -> 1.23.2
Date: Wed, 11 Nov 2026 22:21:30 +0000
Message-ID: <586940.patch.5124f02b22dc@nixpkgs.nixlore.dev>
In-Reply-To: <586940@nixpkgs.nixlore.dev>
References: <586940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586940/commits/5124f02b22dc0b3dcfe1e969c382df79011352b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-policy-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index e15924ef92dc..1f5df5480b92 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -14,7 +14,7 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "open-policy-agent";
-  version = "1.21.2";
+  version = "1.23.2";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ buildGoModule (finalAttrs: {
     owner = "open-policy-agent";
     repo = "opa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4c6AZCTyOIj8NnzkjJg0PsSrrLPwaEwpOAWAyJbmKUI=";
+    hash = "sha256-a0AZFPpV+73VXob5m8DkRH0pJL9a+XKXFNtEGy/4GNs=";
   };
 
-  vendorHash = "sha256-XH55Xf5ENmdOcvOzAOTIhU249rBB/D/44dJeZUKrprM=";
+  vendorHash = "sha256-bfEb5VxLDvtLOQq8c2p9vSPnRyLWWXVma4SVkFWYqls=";
 
   nativeBuildInputs = [ installShellFiles ];
 
