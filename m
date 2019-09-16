From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] Add flake.lock
Date: Mon, 16 Sep 2019 13:11:15 +0000
Message-ID: <68897.patch.b7cbbfff519c@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/b7cbbfff519caf46cbed563ef24439fd36c9bf84
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 flake.lock

diff --git a/flake.lock b/flake.lock
new file mode 100644
index 000000000000..b0dd7a2b6ba8
--- /dev/null
+++ b/flake.lock
@@ -0,0 +1,5 @@
+{
+    "nonFlakeRequires": {},
+    "requires": {},
+    "version": 1
+}
\ No newline at end of file
