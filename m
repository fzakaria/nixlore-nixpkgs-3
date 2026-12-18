From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud: 9.2.0 -> 9.3.0
Date: Fri, 18 Dec 2026 12:42:27 +0000
Message-ID: <604196.patch.1d044bede145@nixpkgs.nixlore.dev>
In-Reply-To: <604196@nixpkgs.nixlore.dev>
References: <604196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604196/commits/1d044bede145589d0ead1e4adda76e8993f3fed7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index c30a531c52b7..7d924ad11ef3 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "9.2.0";
+  version = "9.3.0";
   production = false;
-  hash = "sha256-teSXFj5GVVEE657iP0uQEe/aUXtwoaCNRsLWd9KhcTI=";
+  hash = "sha256-XNmJNNVbKNyVR1mvdsC/fJC1GHOa7KXAwnIn5x6rciM=";
   webVersion = "8.3.0";
   webHash = "sha256-YXxpzoOxaCjqpthcwrji2jlgzQJ4lDd7IZQS36nN6Po=";
   webPnpmDepsHash = "sha256-BAZaU5yLFID96oMm4h92nox/FDP/d/tqdoSNT3DBOj8=";
