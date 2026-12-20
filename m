From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jd-diff-patch: 2.5.0 -> 2.5.1
Date: Sun, 20 Dec 2026 18:53:08 +0000
Message-ID: <605165.patch.ec687e2ba769@nixpkgs.nixlore.dev>
In-Reply-To: <605165@nixpkgs.nixlore.dev>
References: <605165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605165/commits/ec687e2ba76937c33fd9203f69071f0047e76e12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jd-diff-patch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
index d335c7e6aab7..daf071e64847 100644
--- a/pkgs/by-name/jd/jd-diff-patch/package.nix
+++ b/pkgs/by-name/jd/jd-diff-patch/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "jd-diff-patch";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "josephburnett";
     repo = "jd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WH6fweuntzIjoc7HodflPxEPsrJ/9t77d0z22CHjBVA=";
+    hash = "sha256-T0XxMI2aWrtGnWO8+R9qYaJ0bXnkDa7k31O5cgq0d7U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/v2";
