From: "Louis Bettens" <louis@bettens.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add an entry for unique free software licenses
Date: Tue, 24 Jun 2014 14:16:55 +0000
Message-ID: <3072.patch.794b9a2ed8f9@nixpkgs.nixlore.dev>
In-Reply-To: <3072@nixpkgs.nixlore.dev>
References: <3072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3072/commits/794b9a2ed8f969bd69428a4a1a07d52c3d67d5f6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every user of such licenses will probably use their own wording, but we can
consider all these licenses as variants of the same idea.
---
 lib/licenses.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index e49528f2a2e6..1c8fe09f6cec 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -284,4 +284,8 @@
     fullName  = "INRIA Non-Commercial License Agreement";
     url       = "http://compcert.inria.fr/doc/LICENSE";
   };
+
+  # Common name for short, unnamed, included in each source code file
+  # licenses that grant everyone the four freedoms and that's it.
+  freeOther = "free-other";
 }
