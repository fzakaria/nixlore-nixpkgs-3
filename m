From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! doc: document buildRustPackage
Date: Sun, 05 Mar 2017 09:11:07 +0000
Message-ID: <23510.patch.6168042623ae@nixpkgs.nixlore.dev>
In-Reply-To: <23510@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510/commits/6168042623ae9115f1696a9195dd2b49eb91f3f3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 4a4ba3227d46..1646f9ab8982 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -24,7 +24,7 @@ These are not updated very regulary. For daily builds see
 
 Rust applications are packaged by using the `buildRustPackage` helper from `rustPlatform`:
 
-``` from
+```
 with rustPlatform;
 
 buildRustPackage rec {
