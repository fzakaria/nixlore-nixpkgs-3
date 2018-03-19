From: "Andreas Schaefer" <andreas@darkhalo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add psyky to maintainer list
Date: Mon, 19 Mar 2018 00:18:21 +0000
Message-ID: <37353.patch.d09bd9085104@nixpkgs.nixlore.dev>
In-Reply-To: <37353@nixpkgs.nixlore.dev>
References: <37353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37353/commits/d09bd9085104751385ccfefa8b38e00a480eec5a
X-GitHub-Login: psyky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abc47e6beb68..275ff7a804d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2857,6 +2857,11 @@
     email = "philipp@xndr.de";
     name = "Philipp Steinpaß";
   };
+  psyky = {
+    email = "andreas@darkhalo.org";
+    github = "psyky";
+    name = "Andreas Schaefer";
+  };
   puffnfresh = {
     email = "brian@brianmckenna.org";
     github = "puffnfresh";
