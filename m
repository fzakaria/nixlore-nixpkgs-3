From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] Carnix src was wrong
Date: Thu, 02 Nov 2017 20:08:33 +0000
Message-ID: <31150.patch.7d7fe217747c@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/7d7fe217747c9ecee456f867aebf2e711b96b26b
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/carnix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index 4b7aa22af77c..5a3a2a2dd456 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -58,7 +58,7 @@ let kernel = buildPlatform.parsed.kernel.name;
       crateName = "carnix";
       version = "0.4.14";
       authors = [ "pe@pijul.org <pe@pijul.org>" ];
-      src = ./.;
+      sha256 = "1wdmpm3l6nyxxlw9h8h4jrxx63v7xc752mgqlmp5qmlbpnjvcla1";
       inherit dependencies buildDependencies features;
     };
     cc_1_0_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
