From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-cabal-hashes: Update from Hackage at 2018-10-29T21:01:27Z
Date: Mon, 29 Oct 2018 21:32:10 +0000
Message-ID: <49426.patch.008e8cfb65dc@nixpkgs.nixlore.dev>
In-Reply-To: <49426@nixpkgs.nixlore.dev>
References: <49426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49426/commits/008e8cfb65dc81ff0aadac51a3ee8678363f9a62
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index 0be9abba71d6..05d7098c0bc2 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/420a405e4dbccd78b2a471b632b9fe1a1e04502b.tar.gz";
-  sha256 = "01vdbp1yh2s0afijz9ap4590mlpiica7l6k0mpfc0jwzymn9w86n";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/07dce26c430965f6e65d7b930b16a34c411a6365.tar.gz";
+  sha256 = "0mvdr7lb8n2y618igwn9b438zkd6c0d46yc7jd70nk4kkvgmn7g6";
 }
