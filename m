From: "cap" <cap@libre.community>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/86] maintainers: add cap
Date: Fri, 13 Dec 2019 22:38:58 +0000
Message-ID: <75624.patch.039b8d45841c@nixpkgs.nixlore.dev>
In-Reply-To: <75624@nixpkgs.nixlore.dev>
References: <75624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75624/commits/039b8d45841cebf81ec02bd166d0f598ff8c9f6c
X-GitHub-Login: clayrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d608f500094..a475e3d9594e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1110,6 +1110,12 @@
     githubId = 5555066;
     name = "Andrew Cann";
   };
+  cap = {
+    name = "cap";
+    email = "nixos_xasenw9@digitalpostkasten.de";
+    github = "scaredmushroom";
+    githubId = 45340040;
+  };
   carlosdagos = {
     email = "m@cdagostino.io";
     github = "carlosdagos";
