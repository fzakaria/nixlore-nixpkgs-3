From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] carnix src
Date: Sun, 28 Jan 2018 19:34:15 +0000
Message-ID: <34363.patch.3ebcec0f5e16@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363/commits/3ebcec0f5e16e9b0ea3873fd1a0cd05e0106c8f7
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/carnix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index 4d3cdbc2faa3..83c5bd3a5ec8 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -73,7 +73,7 @@ rec {
     crateName = "carnix";
     version = "0.6.4";
     authors = [ "pe@pijul.org <pe@pijul.org>" ];
-    src = include [ "Cargo.toml" "src/main.rs" "src/cache.rs" "src/cfg.rs" "src/krate/mod.rs" "src/krate/prefetch.rs" ] ./.;
+    sha256 = "0r7vk1xdfdnp4yi4fy3dmjc992ys8qr0mh8wyvwi2h2sdpm2mfbs";
     inherit dependencies buildDependencies features;
   };
   cc_1_0_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
