From: "Peter Kolloch" <info@eigenvalue.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add note that nixcrate is deprecated
Date: Sun, 15 Jul 2018 10:21:27 +0000
Message-ID: <43565.patch.424374fb2f75@nixpkgs.nixlore.dev>
In-Reply-To: <43565@nixpkgs.nixlore.dev>
References: <43565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43565/commits/424374fb2f754bf32c9a4e3d7de155578f1592e4
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, remove it from the documentation
---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index b77c41e9b229..5c1d816709df 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -59,7 +59,7 @@ all crate sources of this package. Currently it is obtained by inserting a
 fake checksum into the expression and building the package once. The correct
 checksum can be then take from the failed build.
 
-To install crates with nix there is also an experimental project called
+DEPRECATED: To install crates with nix there is also an experimental project called
 [nixcrates](https://github.com/fractalide/nixcrates).
 
 ## Compiling Rust crates using Nix instead of Cargo
