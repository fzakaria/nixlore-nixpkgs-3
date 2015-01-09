From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update haskell package slack-api to 0.2.1
Date: Fri, 09 Jan 2015 12:37:26 +0000
Message-ID: <5659.patch.805267955996@nixpkgs.nixlore.dev>
In-Reply-To: <5659@nixpkgs.nixlore.dev>
References: <5659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5659/commits/8052679559963c818cd4fe8654f12e38b92b454e
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/slack-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/slack-api/default.nix b/pkgs/development/libraries/haskell/slack-api/default.nix
index d5ed545a17d4..d0e6b32f572e 100644
--- a/pkgs/development/libraries/haskell/slack-api/default.nix
+++ b/pkgs/development/libraries/haskell/slack-api/default.nix
@@ -5,8 +5,8 @@
 
 cabal.mkDerivation (self: {
   pname = "slack-api";
-  version = "0.2";
-  sha256 = "0gw6x57nnc16fm963l8z96cm4xapr4nbbmrbpx73k928a07fdq8j";
+  version = "0.2.1";
+  sha256 = "1k6p60gb13g09y6isr1r90zw548vs4y1fz34amfhdx79g9zm30hy";
   buildDepends = [
     aeson errors HsOpenSSL ioStreams lens lensAeson monadLoops mtl
     network opensslStreams text time transformers websockets wreq
