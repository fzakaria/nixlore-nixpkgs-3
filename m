From: "Brian Jones" <bcj@alasconnect.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add maintainer boj
Date: Thu, 16 Aug 2018 07:44:32 +0000
Message-ID: <45103.patch.7856a66210ea@nixpkgs.nixlore.dev>
In-Reply-To: <45103@nixpkgs.nixlore.dev>
References: <45103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45103/commits/7856a66210ead88d9d1067edf09324415360d265
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f05231f15530..66d741e786c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -534,6 +534,11 @@
     github = "bodil";
     name = "Bodil Stokke";
   };
+  boj = {
+    email = "brian@uncannyworks.com";
+    github = "boj";
+    name = "Brian Jones";
+  };
   boothead = {
     email = "ben@perurbis.com";
     github = "boothead";
