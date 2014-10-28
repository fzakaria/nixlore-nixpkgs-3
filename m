From: "Jiri Marsik" <jiri.marsik89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Added the CECILL 2.0 license
Date: Tue, 28 Oct 2014 13:11:24 +0000
Message-ID: <4697.patch.b4b3368c8ddd@nixpkgs.nixlore.dev>
In-Reply-To: <4697@nixpkgs.nixlore.dev>
References: <4697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4697/commits/b4b3368c8ddd513255ffe7c48e52750e0189d7cb
X-GitHub-Login: jirkamarsik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index fd9b4eaeb315..da5cc3a927df 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -87,6 +87,11 @@ rec {
     fullName = "Common Development and Distribution License 1.0";
   };
 
+  cecill20 = spdx {
+    shortName = "CECILL-2.0";
+    fullName = "CeCILL Free Software License Agreement v2.0";
+  };
+
   cecill-b = spdx {
     shortName = "CECILL-B";
     fullName  = "CeCILL-B Free Software License Agreement";
