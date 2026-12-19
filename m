From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/50] home-assistant-custom-components.bodymiscale: 2026.11.3 -> 2026.12.2
Date: Sat, 19 Dec 2026 22:23:58 +0000
Message-ID: <604828.patch.e59bfe669427@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/e59bfe6694274b0fb41414cf247efe31f01da0eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222358.WvpuQtHH2zdAcjS3J1CGNeqq9eUjZDz5jbHEWTi5-MY@z>

Diff: https://github.com/dckiller51/bodymiscale/compare/2026.11.3...2026.12.2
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
