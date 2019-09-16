From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/39] Remove flake.lock
Date: Mon, 16 Sep 2019 13:11:21 +0000
Message-ID: <68897.patch.f16ca590c7db@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/f16ca590c7dbce162f713a003fdd31bfc49df1b0
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 flake.lock

diff --git a/flake.lock b/flake.lock
deleted file mode 100644
index b0dd7a2b6ba8..000000000000
--- a/flake.lock
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-    "nonFlakeRequires": {},
-    "requires": {},
-    "version": 1
-}
\ No newline at end of file
