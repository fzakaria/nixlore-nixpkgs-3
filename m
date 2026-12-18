From: =?utf-8?q?Thorsten_Ro=C3=9Fner?= <thorsten.rossner@axiq.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add thorsten-at-axiq
Date: Fri, 18 Dec 2026 17:27:49 +0000
Message-ID: <604314.patch.4ea8d95273be@nixpkgs.nixlore.dev>
In-Reply-To: <604314@nixpkgs.nixlore.dev>
References: <604314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604314/commits/4ea8d95273be8b44b077b78734a42c6bb6229cc6
X-GitHub-Login: thorsten-at-axiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e4211dc2f66a..8b233ae654cf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30305,6 +30305,14 @@
     githubId = 4313010;
     name = "Cody Hiar";
   };
+  thorsten-at-axiq = {
+    email = "thorsten.rossner@axiq.eu";
+    github = "thorsten-at-axiq";
+    githubId = 370643157;
+    name = "Thorsten Roßner";
+    matrix = "@thorsten.rossner:matrix.org";
+    keys = [ { fingerprint = "3DF6 4BB0 AE9F 3ECB 8EDA 2514 D12A 9572 DC56 C32E"; } ];
+  };
   thoughtpolice = {
     email = "aseipp@pobox.com";
     github = "thoughtpolice";
