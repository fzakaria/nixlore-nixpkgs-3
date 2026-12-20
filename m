From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inotify-tools: 4.26.291 -> 4.26.298
Date: Sun, 20 Dec 2026 17:29:35 +0000
Message-ID: <605134.patch.9d286157204a@nixpkgs.nixlore.dev>
In-Reply-To: <605134@nixpkgs.nixlore.dev>
References: <605134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605134/commits/9d286157204af163ad8ba81dad55b6db5ad3da59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inotify-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index 8a0224acfdb6..3224d76d5f2a 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inotify-tools";
-  version = "4.26.291";
+  version = "4.26.298";
 
   src = fetchFromGitHub {
     repo = "inotify-tools";
     owner = "inotify-tools";
     rev = finalAttrs.version;
-    hash = "sha256-NOKhLQJiWsV+o7UxNpaDGXH9B1nxei5J/Ho4v1Wfr78=";
+    hash = "sha256-NsEVCLXA+KXyU2ivLNv+edE4WbO84q7X6kkTyX6wyec=";
   };
 
   cargoHash = "sha256-KPbnEx2QmHBHMpwrT6MJkjfKldWqEEfiLDiHlbiGMD4=";
