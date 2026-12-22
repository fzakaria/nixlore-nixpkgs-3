From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.poise: 0.198.0 -> 0.199.0
Date: Tue, 22 Dec 2026 21:11:00 +0000
Message-ID: <606144.patch.5d78bc0ddcad@nixpkgs.nixlore.dev>
In-Reply-To: <606144@nixpkgs.nixlore.dev>
References: <606144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606144/commits/5d78bc0ddcadb3d3b09ea22505e909f46510a069
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/poise/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
index c09da482703a..f75b29af9561 100644
--- a/pkgs/servers/home-assistant/custom-components/poise/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/poise/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "Ecronika";
   domain = "poise";
-  version = "0.198.0";
+  version = "0.199.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "poise-thermostat";
     tag = "v${version}";
-    hash = "sha256-EagduhRKRzdkzfV6iopo0iuoGuffv6ZDEbnU6tRKIz8=";
+    hash = "sha256-G1l34PJp7Jt04C9JWH7ErugJAcDFBs907EmF7R8ruU0=";
   };
 
   nativeCheckInputs = [
