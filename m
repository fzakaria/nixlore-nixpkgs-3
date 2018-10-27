From: "Aaron Janse" <gitduino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add fkill to node-packages-v8.nix
Date: Sat, 27 Oct 2018 20:21:58 +0000
Message-ID: <49308.patch.436b27658e96@nixpkgs.nixlore.dev>
In-Reply-To: <49308@nixpkgs.nixlore.dev>
References: <49308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49308/commits/436b27658e96b6e504ba15f98ba2d64d83646526
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages-v8.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
index 4a6c248e2952..341927806323 100644
--- a/pkgs/development/node-packages/node-packages-v8.nix
+++ b/pkgs/development/node-packages/node-packages-v8.nix
@@ -12462,6 +12462,15 @@ let
         sha1 = "b88673c42009f8821fac2926e99720acee924fae";
       };
     };
+    "fkill-5.3.0" = {
+      name = "fkill";
+      packageName = "fkill";
+      version = "5.3.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/fkill/-/fkill-5.3.0.tgz";
+        sha512 = "AHe4x/k9xHlSNPRya0FOCd42qa6ggmW4gtdy6mR0R1vdWtNq9zMd8nmMR5LB7fTNOA1f1nOU+uqaQHP7NMWmVA==";
+      };
+    };
     "flagged-respawn-1.0.0" = {
       name = "flagged-respawn";
       packageName = "flagged-respawn";
