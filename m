From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencloud-production: 7.2.6 -> 7.2.7, opencloud-production.web: 7.1.7 -> 7.1.8
Date: Fri, 18 Dec 2026 13:01:14 +0000
Message-ID: <604203.patch.a12e086d06cd@nixpkgs.nixlore.dev>
In-Reply-To: <604203@nixpkgs.nixlore.dev>
References: <604203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604203/commits/a12e086d06cd085bd96f705b519a415c23fc8b23
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/production.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
index e78700e6b929..a8a794869ab4 100644
--- a/pkgs/by-name/op/opencloud/production.nix
+++ b/pkgs/by-name/op/opencloud/production.nix
@@ -1,9 +1,9 @@
 import ./generic.nix {
-  version = "7.2.6";
+  version = "7.2.7";
   production = true;
-  hash = "sha256-2Y0+v4tFKjpiixv+LP7mhskZ9XP44s3k/shsfvk3fLc=";
-  webVersion = "7.1.7";
-  webHash = "sha256-GrsurGxOuw5XspqzSF2oexFi3pgemMEGIcpXoCap2no=";
+  hash = "sha256-LsvIJsXei1OLWHr0mAoIzF8IWn2tAhcneqFbJXZAC0M=";
+  webVersion = "7.1.8";
+  webHash = "sha256-KCX1KMUFdujile3IItGYsVQu/GIW3y8/kN3uf43NNLk=";
   webPnpmDepsHash = "sha256-YEdZ5B11I6U140qam7e1TMOacRqUeINhr/TI13ddAa0=";
   idpWebPnpmDepsHash = "sha256-pQ01vBvC29B5oxDWtt7anI5QtFbvQFFBVamQtA2WTNo=";
   nixUpdateExtraArgs = [
