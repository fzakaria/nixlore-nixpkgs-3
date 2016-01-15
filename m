From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] rebar3: refactor
Date: Fri, 15 Jan 2016 22:22:00 +0000
Message-ID: <12409.patch.24a9dcd12f61@nixpkgs.nixlore.dev>
In-Reply-To: <12409@nixpkgs.nixlore.dev>
References: <12409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12409/commits/24a9dcd12f610f7d9309918c00f6ffb58da69dd6
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move registrySnapshot to the erlang-nix github organization
---
 .../tools/build-managers/rebar3/registrySnapshot.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix b/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
index 29d36e3cccc5..378fb382f952 100644
--- a/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
+++ b/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
     version = "0.0.0+build.${rev}";
 
     src = fetchFromGitHub {
-        owner = "gleber";
+        owner = "erlang-nix";
         repo = "hex-pm-registry-snapshots";
         inherit rev;
         sha256 = "1rs3z8psfvy10mzlfvkdzbflgikcnq08r38kfi0f8p5wvi8f8hmh";
