From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adriconf: 2.7.5 -> 2.7.6
Date: Sat, 26 Dec 2026 01:04:40 +0000
Message-ID: <607463.patch.7c7ee79b3ce0@nixpkgs.nixlore.dev>
In-Reply-To: <607463@nixpkgs.nixlore.dev>
References: <607463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607463/commits/7c7ee79b3ce0e13f73fd37a3817343c93591348d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adriconf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adriconf/package.nix b/pkgs/by-name/ad/adriconf/package.nix
index c094d6f7ea9b..8bdca44c58bd 100644
--- a/pkgs/by-name/ad/adriconf/package.nix
+++ b/pkgs/by-name/ad/adriconf/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adriconf";
-  version = "2.7.5";
+  version = "2.7.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "adriconf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6YKoN4EuQAZ+RQPuFuSAFYY+rlf1ogtIs3XkbvwlNKw=";
+    hash = "sha256-dL9me/OHD/b5jEmpRaBFSYEFDomKKUIaR5m7cUDatEs=";
   };
 
   nativeBuildInputs = [
