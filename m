From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.calendar-agenda: 1.2.1 -> 1.5.2
Date: Fri, 01 Jan 2027 21:37:17 +0000
Message-ID: <610304.patch.2d3c7c4ee734@nixpkgs.nixlore.dev>
In-Reply-To: <610304@nixpkgs.nixlore.dev>
References: <610304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610304/commits/2d3c7c4ee7348be8293df047ca8c296d53ab7bc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..b837f8d0d8c4 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -64,10 +64,10 @@ in
 
   calendar-agenda = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-calendar-agenda";
-    version = "1.2.1";
+    version = "1.5.2";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/calendar-agenda/${finalAttrs.version}";
-      hash = "sha256-p6RIndNGifU70JadAbWmTT5RE2kOgEVmXKCaa6CkFp0=";
+      hash = "sha256-Ai2LcxaO4cOT9V3G/ixoQMSVRusByL+Zkpj33TCZPNU=";
       extension = "zip";
       stripRoot = false;
     };
