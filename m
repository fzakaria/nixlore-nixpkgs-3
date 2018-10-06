From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Minor cosmetic changes
Date: Sat, 06 Oct 2018 16:57:09 +0000
Message-ID: <47976.patch.994d97f08b76@nixpkgs.nixlore.dev>
In-Reply-To: <47976@nixpkgs.nixlore.dev>
References: <47976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47976/commits/994d97f08b76ee3b8656f175488dcd5b286064cb
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate/build-crate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 18406301742c..751ad28322fe 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -36,9 +36,9 @@
       green="$(printf '\033[0;32m')" #set green
       boldgreen="$(printf '\033[0;1;32m')" #set bold, and set green.
     fi
-
     ${echo_build_heading colors}
     ${noisily colors verbose}
+
     build_lib() {
        lib_src=$1
        echo_build_heading $lib_src ${libName}
