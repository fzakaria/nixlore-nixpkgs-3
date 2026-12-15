From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: 163.0b1 -> 163.0b4
Date: Tue, 15 Dec 2026 08:33:17 +0000
Message-ID: <602686.patch.dff635a3ebf6@nixpkgs.nixlore.dev>
In-Reply-To: <602686@nixpkgs.nixlore.dev>
References: <602686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602686/commits/dff635a3ebf6ed1695f330d96976614fc1751c6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 442c55aec9c1..1fed7e09720c 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,12 +10,12 @@
 (buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "163.0b1";
+  version = "163.0b4";
   applicationName = "Firefox Developer Edition";
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "1fd45843856b00a641307fa0be17974167a9537906f1ea8769a8c0352f5aa494aaabd27ff7976ad6e39ac263547bd20d1c89a628571da96611f918b48f006e70";
+    sha512 = "380550d7cdc752082e8f928ae4231b372e14c491e49b1e3128249adad0c50c9dea02c97cc9dec35b14af695d8640a54fdfb92037a599e67ea26a737f6dcfda35";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
