From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bodymiscale: 2026.11.3 -> 2026.12.2
Date: Thu, 17 Dec 2026 18:47:02 +0000
Message-ID: <603881.patch.8aaee5039188@nixpkgs.nixlore.dev>
In-Reply-To: <603881@nixpkgs.nixlore.dev>
References: <603881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603881/commits/8aaee50391884a0e8b3872a0eb73399bf85dd9fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/bodymiscale/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
index 08c7de41e139..1767154796e3 100644
--- a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "dckiller51";
   domain = "bodymiscale";
-  version = "2026.11.3";
+  version = "2026.12.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = version;
-    hash = "sha256-j7SoqqzB8DU67/RuGgCPvEeqFIy03x1VAqmZyGky0K8=";
+    hash = "sha256-zsNrYZomvSXod6LOMZaY2EdxjgnA48kEuGFFcNjNZn4=";
   };
 
   dependencies = [
