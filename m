From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] Correct SHA256 for carnix
Date: Thu, 02 Nov 2017 20:08:25 +0000
Message-ID: <31150.patch.ea0cf4b4df9b@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/ea0cf4b4df9b32022dafd5efd0f1187bd91da5e6
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/carnix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index 80480e25ce6f..9e62fc434f80 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -47,7 +47,7 @@ let aho_corasick_0_6_3_ = { dependencies?[], buildDependencies?[], features?[] }
     carnix_0_4_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "carnix";
       version = "0.4.9";
-      sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
+      sha256 = "0qvfgxrzdx30wzl424cp68hm27f3b66g0wq5mkqq8pn57pwglpfs";
       inherit dependencies buildDependencies features;
     };
     cc_1_0_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
