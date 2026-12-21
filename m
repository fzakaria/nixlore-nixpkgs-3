From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiopulse: 0.5.3 -> 0.6.0
Date: Mon, 21 Dec 2026 18:28:29 +0000
Message-ID: <605639.patch.e12cf082a10e@nixpkgs.nixlore.dev>
In-Reply-To: <605639@nixpkgs.nixlore.dev>
References: <605639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605639/commits/e12cf082a10ebc29a81e858411b5362a31611e56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221182829.lPQISZdJ-vneG3lq7vpQO7Z5BPDz3ha_Oa-H9gk5mMk@z>

---
 pkgs/development/python-modules/aiopulse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopulse/default.nix b/pkgs/development/python-modules/aiopulse/default.nix
index e12ee2cd2ee0..1fd230cc3761 100644
--- a/pkgs/development/python-modules/aiopulse/default.nix
+++ b/pkgs/development/python-modules/aiopulse/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopulse";
-  version = "0.5.3";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-acUcJM5ghUKezpYTncDADQTZa6NMyteG6Yu7GFPbuLs=";
+    hash = "sha256-sFgPMpQqND16c2imrvqP5DMvKZPFuurLAVSGWm2b+z4=";
   };
 
   build-system = [ hatchling ];
