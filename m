From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dav1d: 1.5.3 -> 1.5.5
Date: Mon, 21 Dec 2026 06:04:02 +0000
Message-ID: <605353.patch.7b213058e814@nixpkgs.nixlore.dev>
In-Reply-To: <605353@nixpkgs.nixlore.dev>
References: <605353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605353/commits/7b213058e814c3e85368f227a2313e280df533b4
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dav1d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index 89b76c4d94bf..cc508a4dd9c6 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -28,13 +28,13 @@ assert useVulkan -> withExamples;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dav1d";
-  version = "1.5.3";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "videolan";
     repo = "dav1d";
     tag = finalAttrs.version;
-    hash = "sha256-E3da/LJ8HNy1osExmupovqnL8JHgVNzPUCG5F8TJKXQ=";
+    hash = "sha256-wdqkUWbheDvL815VvZXM+V2MopU4gctLB72vRr8zvNs=";
   };
 
   outputs = [
