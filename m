From: "Harsh Sharma" <harsh@codelif.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add codelif
Date: Tue, 15 Dec 2026 11:22:36 +0000
Message-ID: <602729.patch.af1e099e7166@nixpkgs.nixlore.dev>
In-Reply-To: <602729@nixpkgs.nixlore.dev>
References: <602729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602729/commits/af1e099e71666ef082fe9866dc5cb2b7eb48f10b
X-GitHub-Login: codelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b5c9c5fc406b..ff3f416409b6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5857,6 +5857,13 @@
     email = "codenil@proton.me";
     name = "Dan Lock";
   };
+  codelif = {
+    email = "harsh@codelif.in";
+    name = "Harsh Sharma";
+    github = "codelif";
+    githubId = 68972644;
+    keys = [ { fingerprint = "E676 2761 4BDD A9C0 1076  F211 F558 B2A2 512E 1295"; } ];
+  };
   CodeLongAndProsper90 = {
     github = "CodeLongAndProsper90";
     githubId = 50145141;
