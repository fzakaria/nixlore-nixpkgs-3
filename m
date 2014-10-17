From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wip
Date: Fri, 17 Oct 2014 12:53:32 +0000
Message-ID: <4568.patch.c696d3126602@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568/commits/c696d31266022ebb9dcfd748e9bd6bd4144cff6d
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cargo/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cargo/default.nix b/pkgs/development/tools/build-managers/cargo/default.nix
index 4e715f9ea9b4..11befcc55675 100644
--- a/pkgs/development/tools/build-managers/cargo/default.nix
+++ b/pkgs/development/tools/build-managers/cargo/default.nix
@@ -15,6 +15,7 @@ buildRustPackage {
 
   buildInputs = [ pkgconfig openssl cmake zlib ];
 
-  #RUST_PATH = "${zlibStatic}/lib";
+  # TODO: cargo-fetch as a hook?
+  
 
 } // { inherit meta; }
