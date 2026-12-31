From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.banks: 2.5.1 -> 2.5.2
Date: Thu, 31 Dec 2026 16:12:40 +0000
Message-ID: <609884.patch.fa2fa8de8346@nixpkgs.nixlore.dev>
In-Reply-To: <609884@nixpkgs.nixlore.dev>
References: <609884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609884/commits/fa2fa8de8346ca9c2c5b9cf31bc708ad958ba65d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231161240.nshG-N5BcRoqzcn6PzpE2M3nmkYV85t44kUVeJDCbMI@z>

Diff: https://github.com/masci/banks/compare/v2.5.1...v2.5.2

Changelog: https://github.com/masci/banks/releases/tag/v2.5.2
---
 pkgs/development/python-modules/banks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/banks/default.nix b/pkgs/development/python-modules/banks/default.nix
index 993a4c630749..e66ea35272e4 100644
--- a/pkgs/development/python-modules/banks/default.nix
+++ b/pkgs/development/python-modules/banks/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "banks";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "masci";
     repo = "banks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+8TDRnZGPYDG0WFDVvr7Fj+JKT4+/RRjNEs+dqPHtAw=";
+    hash = "sha256-G3PyUUcWrEf44N+HiR2ELjVeUYBi74yBBeRO63GjecI=";
   };
 
   env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
