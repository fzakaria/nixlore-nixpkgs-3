From: "Josef Kemetmueller" <josef.kemetmueller@aon.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add geant4 license
Date: Sun, 31 Jul 2016 19:32:10 +0000
Message-ID: <17409.patch.33b9935878e6@nixpkgs.nixlore.dev>
In-Reply-To: <17409@nixpkgs.nixlore.dev>
References: <17409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17409/commits/33b9935878e6226d93c55fb8370d0c10e685bc42
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This license was left out during the geant4 pull request:
https://github.com/NixOS/nixpkgs/pull/3963
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index f01712500e74..4071fcfd70d2 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -195,6 +195,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Unspecified free software license";
   };
 
+  g4sl = {
+    fullName = "Geant4 Software License";
+    url = https://geant4.web.cern.ch/geant4/license/LICENSE.html;
+  };
+
   gpl1 = spdx {
     spdxId = "GPL-1.0";
     fullName = "GNU General Public License v1.0 only";
