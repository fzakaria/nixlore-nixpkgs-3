From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] teams/manic-systems: init
Date: Thu, 31 Dec 2026 15:01:17 +0000
Message-ID: <609856.patch.67b56038066b@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/67b56038066b1f656fa5f825adb49847b7eaa768
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231150117.WF86pZYhcdrqbfel-kWCTZ_s9j3YaPNpxm_B6bcc_pM@z>

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6bfcf68d0a4f..5c12bfcf08b4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -489,6 +489,18 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  manic-systems = {
+    members = [
+      amaanq
+      atagen
+      faukah
+      max
+      NotAShelf
+    ];
+    scope = "Maintain manic.systems software.";
+    shortName = "manic.systems";
+  };
+
   marketing = {
     github = "marketing-team";
     enableFeatureFreezePing = true;
