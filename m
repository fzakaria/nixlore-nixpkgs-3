From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.satel-integra: 1.7.1 -> 1.8.0
Date: Fri, 18 Dec 2026 05:25:22 +0000
Message-ID: <604070.patch.27425e0956a0@nixpkgs.nixlore.dev>
In-Reply-To: <604070@nixpkgs.nixlore.dev>
References: <604070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604070/commits/27425e0956a0f9a4e3abebef34b78ca58bd899a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/satel-integra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/satel-integra/default.nix b/pkgs/development/python-modules/satel-integra/default.nix
index f0fbbfa63c74..30038c1a1798 100644
--- a/pkgs/development/python-modules/satel-integra/default.nix
+++ b/pkgs/development/python-modules/satel-integra/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "satel-integra";
-  version = "1.7.1";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "c-soft";
     repo = "satel_integra";
     tag = version;
-    hash = "sha256-erNkq/azDvgpWmihbArIGJlD7qjWxa/G0L5k+vjPdWw=";
+    hash = "sha256-tTZfLb7it2B5rhpquP6nB+RIVunkdTpEtFs1a1Nz3NQ=";
   };
 
   build-system = [
