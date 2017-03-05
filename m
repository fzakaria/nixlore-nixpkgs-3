From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] doc: Add reference to nixcrates
Date: Sun, 05 Mar 2017 09:11:01 +0000
Message-ID: <23510.patch.0010eb78873a@nixpkgs.nixlore.dev>
In-Reply-To: <23510@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510/commits/0010eb78873a96575ab8fe66ac8827bdbfc8b352
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 69cecc4a4c0f..19b269af408d 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -24,6 +24,9 @@ There are also `rustUnstable` and `rustNightly` package sets available,
 though, as nixpkgs does not update the nightlies very often, one should rather
 use an alternative approach for installing the nightly version of rust.
 
+There is, however [nixcrates](https://github.com/fractalide/nixcrates)
+which might be used to install crates with nix.
+
 ## Using Rust nightlies (with an overlay)
 
 Mozilla provides an overlay for nixpkgs which can be used to bring a nightly
