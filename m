From: "Harsh Sharma" <harsh@codelif.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add codelif
Date: Tue, 15 Dec 2026 11:22:36 +0000
Message-ID: <602729.patch.02850aebc776@nixpkgs.nixlore.dev>
In-Reply-To: <602729@nixpkgs.nixlore.dev>
References: <602729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602729/commits/02850aebc77603c285ff6a3e2f5f42e35904e8d4
X-GitHub-Login: codelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215112236.NqT2o4wt5l6QBYWJ_H0JAy5guhp-r7-v-j6o-OZpZBA@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86de3fc8b7d8..c3bf0945a025 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5819,6 +5819,13 @@
     email = "fseusb@gmail.com";
     name = "cassie";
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
