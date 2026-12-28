From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-discogs-client: 2.10 -> 2.11
Date: Mon, 28 Dec 2026 12:49:02 +0000
Message-ID: <608459.patch.43ad12b9e2c4@nixpkgs.nixlore.dev>
In-Reply-To: <608459@nixpkgs.nixlore.dev>
References: <608459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608459/commits/43ad12b9e2c400bf454fb90a22bb27365561badc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-discogs-client/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python3-discogs-client/default.nix b/pkgs/development/python-modules/python3-discogs-client/default.nix
index 25c5721cef31..48f0d89da7e0 100644
--- a/pkgs/development/python-modules/python3-discogs-client/default.nix
+++ b/pkgs/development/python-modules/python3-discogs-client/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python3-discogs-client";
-  version = "2.10";
+  version = "2.11";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "joalla";
     repo = "discogs_client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Dx0KSYP15+izEfNSGfEw8lpjqSQPuhQkGntRA4srmo=";
+    hash = "sha256-LRB2QbCYr5niwu8r42zjIXFOjIncfKq8QJpWrXfgHsE=";
   };
 
   propagatedBuildInputs = [
