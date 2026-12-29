From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mypyllant: 0.9.27 -> 0.9.28
Date: Tue, 29 Dec 2026 20:40:22 +0000
Message-ID: <609101.patch.a29f562ca4ca@nixpkgs.nixlore.dev>
In-Reply-To: <609101@nixpkgs.nixlore.dev>
References: <609101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609101/commits/a29f562ca4ca60eb11076ea9f310ca82179ca57b
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mypyllant/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index 2178e1444ae8..e7a633b98fd5 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -20,13 +20,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "signalkraft";
   domain = "mypyllant";
-  version = "0.9.27";
+  version = "0.9.28";
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "mypyllant-component";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8f5sIorapzNGAKsSOxH9xORXLpBlgat5YrIqr5dy1S4=";
+    hash = "sha256-IO+KJtUGEF4cDUVyMoo5j/26qoQ/ff7IJ23Il9FilbI=";
   };
 
   dependencies = [
