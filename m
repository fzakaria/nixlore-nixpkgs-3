From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.licenses: add DSAL
Date: Sun, 29 Nov 2026 18:16:04 +0000
Message-ID: <595159.patch.7d7b1c533eb9@nixpkgs.nixlore.dev>
In-Reply-To: <595159@nixpkgs.nixlore.dev>
References: <595159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595159/commits/7d7b1c533eb9f801c2e25d19c205aed8c03a2294
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129181604.yDv2nrTIJYO195SLZfclGb2DPBmukCIuQlnlXpFO7IU@z>

---
 lib/licenses/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 2ea18af306d2..66e6c022d718 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -550,6 +550,13 @@ lib.mapAttrs mkLicense (
       fullName = "Detection Rule License 1.0";
     };
 
+    dsal = {
+      fullName = "Dragonfly Source-Available License";
+      url = "https://github.com/dragonflydb/dragonfly/blob/v2.1/LICENSE.md";
+      free = false;
+      redistributable = false;
+    };
+
     dtoa = {
       spdxId = "dtoa";
       fullName = "dtoa License";
