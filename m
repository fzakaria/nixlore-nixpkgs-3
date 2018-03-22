From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] examples: cross-darwin?
Date: Thu, 22 Mar 2018 02:55:07 +0000
Message-ID: <37606.patch.17deec4509f2@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/17deec4509f208b008dbb952540977f03f97eb52
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 848737700b0b..d06e18b0457b 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -100,6 +100,12 @@ rec {
     libc = "libSystem";
     platform = {};
   };
+  darwin = {
+    config = "x86_64-darwin";
+    arch = "x86_64";
+    libc = "libSystem";
+    platform = {};
+  };
 
   #
   # Windows
