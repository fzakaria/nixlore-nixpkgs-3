From: "Jasper Mayone" <nix@jaspermayone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add jaspermayone
Date: Wed, 09 Sep 2026 23:05:19 +0000
Message-ID: <561754.patch.efce4cc3cf8e@nixpkgs.nixlore.dev>
In-Reply-To: <561754@nixpkgs.nixlore.dev>
References: <561754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561754/commits/efce4cc3cf8e051e48839a921101cf476316ee4f
X-GitHub-Login: jaspermayone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909230519.V66d9tXck3tFPjMG2eA1HFuAg4z7ntjvHedkhV_Crgs@z>

Assisted-by: Claude Code (claude-opus-5)
---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b5d6b70faccc..c9bbd75e7388 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12908,6 +12908,17 @@
       }
     ];
   };
+  jaspermayone = {
+    email = "nix@jaspermayone.com";
+    github = "jaspermayone";
+    githubId = 65788728;
+    name = "Jasper Mayone";
+    keys = [
+      {
+        fingerprint = "00E6 43C2 1FAC 965F FB28  D3B7 14D0 D45A 1DAD AAFA";
+      }
+    ];
+  };
   jaspersurmont = {
     email = "jasper@surmont.dev";
     github = "jaspersurmont";
