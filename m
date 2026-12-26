From: "udf" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add udf
Date: Sat, 26 Dec 2026 21:08:06 +0000
Message-ID: <607770.patch.b8860f59e2ee@nixpkgs.nixlore.dev>
In-Reply-To: <607770@nixpkgs.nixlore.dev>
References: <607770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607770/commits/b8860f59e2ee99cbaf68c71e7cde0c6a8d862ecf
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 840f6657fa18..bec08ae8690b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31380,6 +31380,13 @@
     github = "UARTman";
     githubId = 21099202;
   };
+  udf = {
+    email = "tabhooked+nix@gmail.com";
+    github = "udf";
+    githubId = 13610073;
+    name = "Samara";
+    keys = [ { fingerprint = "13BF 4F4E A8B3 885E 16EE  FE8F E94E 4702 E3C6 D729"; } ];
+  };
   udono = {
     email = "udono@virtual-things.biz";
     github = "udono";
