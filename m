From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.elixir: set default version to 1.20
Date: Fri, 18 Dec 2026 14:03:20 +0000
Message-ID: <604222.patch.918e70b2b52b@nixpkgs.nixlore.dev>
In-Reply-To: <604222@nixpkgs.nixlore.dev>
References: <604222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604222/commits/918e70b2b52bacb9059334521f7af66884bbf6bd
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index b59983b0b13f..741be5767840 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -45,7 +45,7 @@ makeScopeWithSplicing' {
       elvis-erlang = callPackage ./elvis-erlang { };
 
       # BEAM-based languages.
-      elixir = self.elixir_1_18;
+      elixir = self.elixir_1_20;
 
       elixir_1_20 = callPackage ../interpreters/elixir/1.20.nix {
         debugInfo = true;
