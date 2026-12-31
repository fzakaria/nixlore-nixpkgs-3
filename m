From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-cmd: 1.0.4 -> 1.1.0
Date: Thu, 31 Dec 2026 16:46:44 +0000
Message-ID: <609897.patch.9ce65e086fe6@nixpkgs.nixlore.dev>
In-Reply-To: <609897@nixpkgs.nixlore.dev>
References: <609897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609897/commits/9ce65e086fe627c63fd5b70fd3938ff86df09ab3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-cmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obs-cmd/package.nix b/pkgs/by-name/ob/obs-cmd/package.nix
index d940fe569e17..a76df6bf8538 100644
--- a/pkgs/by-name/ob/obs-cmd/package.nix
+++ b/pkgs/by-name/ob/obs-cmd/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "obs-cmd";
-  version = "1.0.4";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "grigio";
     repo = "obs-cmd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5WnlaCOm3ttZ0+xNCuR9AfiNytDnz1j+HcgGUZBYzqM=";
+    hash = "sha256-+EM/3p6YraFxNrRibXhSGDvVThaWAyvTMDjU1obe8tg=";
   };
 
-  cargoHash = "sha256-qOZoHzymPvbOIhIQz1TuH7wKHsL2ZJjJcnqYb3Roxrc=";
+  cargoHash = "sha256-8wQp5VP3NFtIgUqqjfwf4VN0fz4thfeQCHiOTzDpis4=";
 
   meta = {
     description = "Minimal CLI to control OBS Studio via obs-websocket";
