From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.elegoo_printer: 2.16.0 -> 2.18.0
Date: Tue, 29 Dec 2026 14:58:34 +0000
Message-ID: <608960.patch.bbec0ac2cd64@nixpkgs.nixlore.dev>
In-Reply-To: <608960@nixpkgs.nixlore.dev>
References: <608960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608960/commits/bbec0ac2cd6467e8fd5deecb29ff3653ceb52503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/elegoo_printer/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
index 01b2aaca40e2..182cf04755e6 100644
--- a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
@@ -20,13 +20,13 @@
 buildHomeAssistantComponent rec {
   owner = "danielcherubini";
   domain = "elegoo_printer";
-  version = "2.16.0";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "danielcherubini";
     repo = "elegoo-homeassistant";
     tag = "v${version}";
-    hash = "sha256-zUZKWjUGoNkW371xVawdNKf1SmqnIGWX2q7eOMxpQVg=";
+    hash = "sha256-atzkl0wOTSFNfLIY4iCclKVXFnOi2sUG/3MLEd2cvHc=";
   };
 
   dependencies = [
