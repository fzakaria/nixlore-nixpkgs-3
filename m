From: "Sam Wilson" <swilson@offchainlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.licenses: add PolyForm-Noncommercial-1.0.0
Date: Thu, 24 Dec 2026 17:29:54 +0000
Message-ID: <606981.patch.c17cb00cd9f3@nixpkgs.nixlore.dev>
In-Reply-To: <606981@nixpkgs.nixlore.dev>
References: <606981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606981/commits/c17cb00cd9f31be378c5192bb32d97948a614656
X-GitHub-Login: SamWilsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://polyformproject.org/licenses/noncommercial/1.0.0
---
 lib/licenses/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 2ea18af306d2..c70878974ad0 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1409,6 +1409,13 @@ lib.mapAttrs mkLicense (
       fullName = "PHP License v3.01";
     };
 
+    polyformNoncommercial100 = {
+      spdxId = "PolyForm-Noncommercial-1.0.0";
+      fullName = "PolyForm Noncommercial License 1.0.0";
+      url = "https://polyformproject.org/licenses/noncommercial/1.0.0";
+      free = false;
+    };
+
     postgresql = {
       spdxId = "PostgreSQL";
       fullName = "PostgreSQL License";
