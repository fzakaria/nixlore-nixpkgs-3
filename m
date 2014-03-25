From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] licenses: add Sleepycat Public License
Date: Tue, 25 Mar 2014 02:25:14 +0000
Message-ID: <2028.patch.023464f13fda@nixpkgs.nixlore.dev>
In-Reply-To: <2028@nixpkgs.nixlore.dev>
References: <2028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2028/commits/023464f13fdab2cfe51ac8acdad116c670ba7151
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d82402cd3af9..603fddcb8577 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -248,4 +248,10 @@
     fullName = "Zope Public License 2.1";
     url = "http://old.zope.org/Resources/License/ZPL-2.1";
   };
+
+  sleepycat = {
+    shortName = "Sleepycat";
+    fullName  = "Sleepycat Public License";
+    url       = "https://en.wikipedia.org/wiki/Sleepycat_License";
+  };
 }
