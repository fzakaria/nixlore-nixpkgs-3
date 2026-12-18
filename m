From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencloud: 9.2.0 -> 9.3.0, opencloud-web: 8.3.0 -> 9.0.0
Date: Fri, 18 Dec 2026 13:01:13 +0000
Message-ID: <604203.patch.2e18389d79e5@nixpkgs.nixlore.dev>
In-Reply-To: <604203@nixpkgs.nixlore.dev>
References: <604203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604203/commits/2e18389d79e5196d3db67301577b35499735f0cd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opencloud-eu/opencloud/compare/v9.2.0...v9.3.0

Changelog: https://github.com/opencloud-eu/opencloud/blob/v9.3.0/CHANGELOG.md
---
 pkgs/by-name/op/opencloud/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index c30a531c52b7..3d4ce47f005e 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,10 +1,10 @@
 import ./generic.nix {
-  version = "9.2.0";
+  version = "9.3.0";
   production = false;
-  hash = "sha256-teSXFj5GVVEE657iP0uQEe/aUXtwoaCNRsLWd9KhcTI=";
-  webVersion = "8.3.0";
-  webHash = "sha256-YXxpzoOxaCjqpthcwrji2jlgzQJ4lDd7IZQS36nN6Po=";
-  webPnpmDepsHash = "sha256-BAZaU5yLFID96oMm4h92nox/FDP/d/tqdoSNT3DBOj8=";
+  hash = "sha256-XNmJNNVbKNyVR1mvdsC/fJC1GHOa7KXAwnIn5x6rciM=";
+  webVersion = "9.0.0";
+  webHash = "sha256-BMHxGbljzTQOgRqFhWM+fDW8QcV4KBYGPEi64fzAuKI=";
+  webPnpmDepsHash = "sha256-ZB3lWVe0lkDKlzeHmQKT+JsVWSpDHZ8FV5kOKOK26nY=";
   idpWebPnpmDepsHash = "sha256-k6CzXQuUMXWiUnviljRx1u1ApmORRZhdlUQBlgMh02I=";
   nixUpdateExtraArgs = [
     "--override-filename"
