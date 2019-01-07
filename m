From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Add jakewaksbaum as a maintainer
Date: Mon, 07 Jan 2019 21:09:44 +0000
Message-ID: <53599.patch.fb7acdec80e9@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599/commits/fb7acdec80e946c0a45231a1147a99e7c76a54b7
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c76210d86a46..03753ca93f89 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1953,6 +1953,11 @@
     github = "jakelogemann";
     name = "Jake Logemann";
   };
+  jakewaksbaum = {
+    email = "jake.waksbaum@gmail.com";
+    github = "jbaum98";
+    name = "Jake Waksbaum";
+  };
   jammerful = {
     email = "jammerful@gmail.com";
     github = "jammerful";
