From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mypyllant: 0.9.21 -> 0.9.27
Date: Sat, 19 Dec 2026 14:13:09 +0000
Message-ID: <604672.patch.54d10f446bc0@nixpkgs.nixlore.dev>
In-Reply-To: <604672@nixpkgs.nixlore.dev>
References: <604672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604672/commits/54d10f446bc0c0acb4f67d6a2071e10c2e59e142
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mypyllant/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index 2c78659cf58b..2178e1444ae8 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -20,13 +20,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "signalkraft";
   domain = "mypyllant";
-  version = "0.9.21";
+  version = "0.9.27";
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "mypyllant-component";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GLNO1ParujXuLfRBaLnPUUFiU2DFSuw8pdW7KomULvg=";
+    hash = "sha256-8f5sIorapzNGAKsSOxH9xORXLpBlgat5YrIqr5dy1S4=";
   };
 
   dependencies = [
