From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud{34,35}Packages.apps.memories: 11.1.4 -> 11.1.5
Date: Fri, 18 Dec 2026 15:02:34 +0000
Message-ID: <604245.patch.0f1616df7e2c@nixpkgs.nixlore.dev>
In-Reply-To: <604245@nixpkgs.nixlore.dev>
References: <604245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604245/commits/0f1616df7e2c4f36785b180a4e4f8617b8f052f7
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index c8cfb95b1f12..e7cfa2ba2803 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -20,10 +20,10 @@ let
       vendorHash = null;
     };
     "34" = {
-      version = "11.1.4";
-      appHash = "sha256-ObXsa/F1M0Qy6MQJoEhNqGb/+QPGNJQsyzxBgJ+QY1M=";
-      srcHash = "sha256-8ZGPfx3bQyUHoh0huuYgA5utCl69SVkRYz0+tumGOGY=";
-      vendorHash = "sha256-rEJXO55TKg3GMV5/5JQsRf0tktzNQovY9ONtDFuznqk=";
+      version = "11.1.5";
+      appHash = "sha256-YBcFX53LXmUlu0rS8zmN6Ri5LKDShWNbT08RcCgFBQg=";
+      srcHash = "sha256-A9xreE2po5sSl1FJmyYAuORDeAEMlaLJdsCo3G927sw=";
+      vendorHash = "sha256-8dIV0Xdr8q4KTLmfX0/q29Py6hVpTFvPP1+JdwENvE4=";
     };
     "35" = latestVersionForNc."34";
   };
