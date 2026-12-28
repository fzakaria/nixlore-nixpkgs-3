From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.fmd: 1.2.2 -> 1.2.3
Date: Mon, 28 Dec 2026 06:47:20 +0000
Message-ID: <608368.patch.ba672f788a60@nixpkgs.nixlore.dev>
In-Reply-To: <608368@nixpkgs.nixlore.dev>
References: <608368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608368/commits/ba672f788a6039170202ded3633b192d1dc8ea6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/custom-components/fmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fmd/package.nix b/pkgs/servers/home-assistant/custom-components/fmd/package.nix
index 0d35f747b474..9faea97f1420 100644
--- a/pkgs/servers/home-assistant/custom-components/fmd/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fmd/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "devinslick";
   domain = "fmd";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "devinslick";
     repo = "home-assistant-fmd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b+8PZuZBHI/La7YNse7tFdVK1g6WTCdKJttefVp+ru0=";
+    hash = "sha256-bsnflDh1xfMVVzY5xR/tSUEpo7Gv/LneTcZQR0UBllY=";
   };
 
   dependencies = [ fmd-api ];
