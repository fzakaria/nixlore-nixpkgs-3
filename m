From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.frigidaire: 0.4.5 -> 0.4.6
Date: Wed, 02 Dec 2026 00:07:32 +0000
Message-ID: <596348.patch.296e418ea7be@nixpkgs.nixlore.dev>
In-Reply-To: <596348@nixpkgs.nixlore.dev>
References: <596348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596348/commits/296e418ea7be33eb4750177a6f27b501907faeaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/frigidaire/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
index 92995b5949c4..378560a9bc17 100644
--- a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bm1549";
   domain = "frigidaire";
-  version = "0.4.5";
+  version = "0.4.6";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-frigidaire";
     tag = version;
-    hash = "sha256-37Boo4Z+uB4kFTJUNAj8G3bYx++Bf3seAhwOnH72IEA=";
+    hash = "sha256-7qqBIRKvH1D6A8CVf5kz176tn5eMVZ8Xq21/kVQPky8=";
   };
 
   dependencies = [ frigidaire ];
