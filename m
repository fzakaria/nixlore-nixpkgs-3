From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amneziawg-go: 3.1.20261116 -> 3.1.20261221
Date: Mon, 21 Dec 2026 18:26:21 +0000
Message-ID: <605638.patch.655e3adac1e9@nixpkgs.nixlore.dev>
In-Reply-To: <605638@nixpkgs.nixlore.dev>
References: <605638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605638/commits/655e3adac1e94dc12a67c0e0f7c95b75459a53b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amneziawg-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amneziawg-go/package.nix b/pkgs/by-name/am/amneziawg-go/package.nix
index 72872430a15c..a033a01b4490 100644
--- a/pkgs/by-name/am/amneziawg-go/package.nix
+++ b/pkgs/by-name/am/amneziawg-go/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "amneziawg-go";
-  version = "3.1.20261116";
+  version = "3.1.20261221";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/FHxgB8mFm1qVhRMDS7GSGIiRLoPFCjm233eFH24FRY=";
+    hash = "sha256-9G0zlPnBAge70nWrMWQy/ECluht+q6/ZLb5D1KOpJu0=";
   };
 
   postPatch = ''
