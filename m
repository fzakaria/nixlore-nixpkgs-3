From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add segv
Date: Wed, 16 Dec 2026 15:52:24 +0000
Message-ID: <603245.patch.6b7683b5999e@nixpkgs.nixlore.dev>
In-Reply-To: <603245@nixpkgs.nixlore.dev>
References: <603245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603245/commits/6b7683b5999e585dad9670d6957f0db1a1c728a6
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index afc7f6a66e21..e98f5b31a77f 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1471,6 +1471,12 @@ lib.mapAttrs mkLicense (
       fullName = "Ruby License";
     };
 
+    segv = {
+      fullName = "SEGV License";
+      free = false;
+      url = "https://xn--gckvb8fzb.com/segv/";
+    };
+
     sendmail = {
       spdxId = "Sendmail";
       fullName = "Sendmail License";
