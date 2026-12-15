From: "Harsh Sharma" <harsh@codelif.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add codelif
Date: Tue, 15 Dec 2026 11:22:36 +0000
Message-ID: <602729.patch.1aad2d07c459@nixpkgs.nixlore.dev>
In-Reply-To: <602729@nixpkgs.nixlore.dev>
References: <602729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602729/commits/1aad2d07c45927e5c44bb02611fa7d6eb8a6be93
X-GitHub-Login: codelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86de3fc8b7d8..422148b7ea87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5825,6 +5825,13 @@
     email = "jupiter@m.rdis.dev";
     name = "Scott Little";
   };
+  codelif = {
+    email = "harsh@codelif.in";
+    name = "Harsh Sharma";
+    github = "codelif";
+    githubId = 68972644;
+    keys = [ { fingerprint = "E676 2761 4BDD A9C0 1076  F211 F558 B2A2 512E 1295"; } ];
+  };
   coderofsalvation = {
     github = "coderofsalvation";
     githubId = 180068;
