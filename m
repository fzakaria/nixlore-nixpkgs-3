From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-sabnzbd-exporter: 0.1.80 -> 0.1.84
Date: Fri, 01 Jan 2027 19:07:21 +0000
Message-ID: <610252.patch.49d32b9bff2d@nixpkgs.nixlore.dev>
In-Reply-To: <610252@nixpkgs.nixlore.dev>
References: <610252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610252/commits/49d32b9bff2dd594bde811cfcdcc44c3036f08f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix b/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix
index 927ee93ecde9..fc92450d28fc 100644
--- a/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sabnzbd_exporter";
-  version = "0.1.80";
+  version = "0.1.84";
 
   pyproject = false;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
     owner = "msroest";
     repo = "sabnzbd_exporter";
     tag = version;
-    hash = "sha256-9oL9Zbzzbr0hZjOdkaH86Tho6gaR+/6uAMreLwYzB8o=";
+    hash = "sha256-ApqjQIyhXKjC49iKx7dCYOLO3/W0EsnjfLf9vvTLRVA=";
   };
 
   propagatedBuildInputs = with python3Packages; [
