From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass-queue: 0.11.0 -> 1.0.0
Date: Thu, 17 Dec 2026 23:44:33 +0000
Message-ID: <604002.patch.389491090822@nixpkgs.nixlore.dev>
In-Reply-To: <604002@nixpkgs.nixlore.dev>
References: <604002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604002/commits/3894910908224c069c5b9538687ca216211bc088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mass-queue/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 6478c410f358..014d0d091baa 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "droans";
   domain = "mass_queue";
-  version = "0.11.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "mass_queue";
     tag = version;
-    hash = "sha256-PpE5hZTGTkgqB8SYjTN0vIKtPUoqbYX5UskwnXbJz44=";
+    hash = "sha256-wnNbtYMtRysVCyCeyqugjwZYwAzI8QHMSBw5hGuRZJU=";
   };
 
   dependencies = [
