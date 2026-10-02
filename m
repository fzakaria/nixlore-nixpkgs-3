From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.discogs-client: 2.10 -> 2.11
Date: Fri, 02 Oct 2026 19:42:46 +0000
Message-ID: <569557.patch.24ebe16dce45@nixpkgs.nixlore.dev>
In-Reply-To: <569557@nixpkgs.nixlore.dev>
References: <569557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569557/commits/24ebe16dce45070978261d5e1212bf9c2c78b51e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discogs-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discogs-client/default.nix b/pkgs/development/python-modules/discogs-client/default.nix
index eb175773906a..9b942353668d 100644
--- a/pkgs/development/python-modules/discogs-client/default.nix
+++ b/pkgs/development/python-modules/discogs-client/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "discogs-client";
-  version = "2.10";
+  version = "2.11";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "joalla";
     repo = "discogs_client";
     tag = "v${version}";
-    hash = "sha256-1Dx0KSYP15+izEfNSGfEw8lpjqSQPuhQkGntRA4srmo=";
+    hash = "sha256-LRB2QbCYr5niwu8r42zjIXFOjIncfKq8QJpWrXfgHsE=";
   };
 
   propagatedBuildInputs = [
