From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove null fields
Date: Mon, 05 Mar 2018 16:16:35 +0000
Message-ID: <36347.patch.5e8bdb8972f8@nixpkgs.nixlore.dev>
In-Reply-To: <36347@nixpkgs.nixlore.dev>
References: <36347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36347/commits/5e8bdb8972f83d455bbd633808aaf1d037cc8d7d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers-list.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers-list.nix b/lib/maintainers-list.nix
index f397ee0ddb8c..608c36e91d2a 100644
--- a/lib/maintainers-list.nix
+++ b/lib/maintainers-list.nix
@@ -470,7 +470,7 @@
     name = "Pascal Bach";
   };
   backuitist = {
-    email = null;
+    email = "biethb@gmail.com";
     github = "backuitist";
     name = "Bruno Bieth";
   };
@@ -2691,9 +2691,9 @@
     name = "Pierre Carrier";
   };
   periklis = {
-    email = null;
+    email = "theopompos@gmail.com";
     github = "periklis";
-    name = "theopompos@gmail.com";
+    name = "Periklis Tsirakidis";
   };
   pesterhazy = {
     email = "pesterhazy@gmail.com";
