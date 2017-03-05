From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! doc: Add rust documentation
Date: Sun, 05 Mar 2017 09:11:08 +0000
Message-ID: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
In-Reply-To: <23510@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510/commits/c7495cb6a0aba5b661fcca44a3b19468f58006ab
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 1646f9ab8982..f4370d5e7067 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -83,9 +83,9 @@ Or using the attribute with nix-shell:
     $ nix-shell -p nixos.rustChannels.stable.rust
 
 To install the beta or nightly channel, "stable" should be substituted by
-"nightly" and "beta", or
+"nightly" or "beta", or
 use the function provided by this overlay to pull a version based on a
 build date.
 
-The overlay automatically update itself as it uses the same source as
+The overlay automatically updates itself as it uses the same source as
 [rustup](https://www.rustup.rs/).
