From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] /lib/default.nix: Add file docstring & unit test hint
Date: Thu, 30 Mar 2017 20:08:10 +0000
Message-ID: <24482.patch.92456e4ed584@nixpkgs.nixlore.dev>
In-Reply-To: <24482@nixpkgs.nixlore.dev>
References: <24482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24482/commits/92456e4ed584816fefe1b8627ce29dba3178b014
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index cb9a9b0bd4d0..08d14f86949b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -1,3 +1,8 @@
+/* Library of low-level helper functions for nix expressions.
+ *
+ * Please implement (mostly) exhaustive unit tests
+ * for new functions in `./tests.nix'.
+ */
 let
 
   # trivial, often used functions
