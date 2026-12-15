From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] relic: 8.3.0 -> 8.3.1
Date: Tue, 15 Dec 2026 16:25:02 +0000
Message-ID: <602842.patch.d73dbf1fe6e9@nixpkgs.nixlore.dev>
In-Reply-To: <602842@nixpkgs.nixlore.dev>
References: <602842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602842/commits/d73dbf1fe6e976586612891d5feb7825b6451f60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/relic/package.nix b/pkgs/by-name/re/relic/package.nix
index a05de4c38cce..5c661c37ea83 100644
--- a/pkgs/by-name/re/relic/package.nix
+++ b/pkgs/by-name/re/relic/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "relic";
-  version = "8.3.0";
+  version = "8.3.1";
 
   src = fetchFromGitHub {
     owner = "sassoftware";
     repo = "relic";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-frVcE/UREdnmVVlRHqj18Y0sCJdAJIiFJjsLfDjtmiw=";
+    sha256 = "sha256-ps/lmqRjpjJtbox4C8sa/ke7vCQ9T49U2ZBpB9VsyU8=";
   };
 
-  vendorHash = "sha256-9RWpwH1TC3jLQA0cTN6VbG/Ip4hDGdoKKIe+Q2+i/R8=";
+  vendorHash = "sha256-nhHBhdxZ47yJ1bGgXw9LLaWWSMpwaNT0LC56cdnqRvY=";
 
   ldflags = [
     "-s"
