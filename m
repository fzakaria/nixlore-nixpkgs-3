From: "Jonathan Cao" <caojiasen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add caoculus
Date: Thu, 24 Dec 2026 00:37:22 +0000
Message-ID: <606718.patch.60dacf862b77@nixpkgs.nixlore.dev>
In-Reply-To: <606718@nixpkgs.nixlore.dev>
References: <606718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606718/commits/60dacf862b7759d97b9f0a0e2bb72a07359087fb
X-GitHub-Login: caoculus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8124f3ee0358..4cc9904779bf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4938,6 +4938,12 @@
     githubId = 5555066;
     name = "Andrew Cann";
   };
+  caoculus = {
+    name = "Jonathan Cao";
+    email = "caojiasen@gmail.com";
+    github = "caoculus";
+    githubId = 46770720;
+  };
   cap = {
     name = "cap";
     email = "nixos_xasenw9@digitalpostkasten.de";
