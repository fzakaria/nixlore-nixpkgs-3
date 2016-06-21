From: "Florian" <fmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir: 1.2.6 -> 1.3.0
Date: Tue, 21 Jun 2016 15:19:30 +0000
Message-ID: <16400.patch.0e4e7cf7ca01@nixpkgs.nixlore.dev>
In-Reply-To: <16400@nixpkgs.nixlore.dev>
References: <16400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16400/commits/0e4e7cf7ca01e62a9a34a51313cfac411f36c4ff
X-GitHub-Login: fmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index 5d977ea799ac..fe78b9660807 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   name = "elixir-${version}";
-  version = "1.2.6";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "elixir-lang";
     repo = "elixir";
     rev = "v${version}";
-    sha256 = "0zrsy0jy33m7krpwf1vymmiirl068sj4hfjji77wkhn8k88awmfb";
+    sha256 = "06y8v239d5r3zr9s9mw19ws99qm7niicz69pqhawvg5qm4qxhvkr";
   };
 
   buildInputs = [ erlang rebar makeWrapper ];
