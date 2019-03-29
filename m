From: "Greg Roodt" <greg@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .
Date: Fri, 29 Mar 2019 21:29:04 +0000
Message-ID: <58557.patch.65bb6be6c738@nixpkgs.nixlore.dev>
In-Reply-To: <58557@nixpkgs.nixlore.dev>
References: <58557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58557/commits/65bb6be6c7388ab9afeb2f45fd3d6f6c7c23f067
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index eb9f0d106d10..c3da307d8ce5 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -241,6 +241,7 @@ stdenv.mkDerivation rec {
   # Change this to $(mktemp -d) as soon as we figure out why.
 
   buildPhase = ''
+    # Hello
     export TMPDIR=/tmp/.bazel-$UID
     ./compile.sh
     scripts/generate_bash_completion.sh \
