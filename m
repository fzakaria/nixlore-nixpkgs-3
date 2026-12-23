From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pi-hole-v6: 1.24.0 -> 1.25.0
Date: Wed, 23 Dec 2026 10:43:43 +0000
Message-ID: <606348.patch.b3fd71a49ed8@nixpkgs.nixlore.dev>
In-Reply-To: <606348@nixpkgs.nixlore.dev>
References: <606348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606348/commits/b3fd71a49ed8d3f6ba3063f88768d0db63c8e7d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/pi-hole-v6/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index 8f43b21f1f7c..edeb4f2ab538 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "bastgau";
   domain = "pi_hole_v6";
-  version = "1.24.0";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-pi-hole-v6";
     tag = "v${version}";
-    hash = "sha256-xB6DXXDaf1kPpPfAAq395zMAskj+4/IEKGnuH63MFLc=";
+    hash = "sha256-EsXmYKKPxxsBbX8xNjiRyW4LC5nrwPyCpyrDk/xi5gM=";
   };
 
   # has no tests
