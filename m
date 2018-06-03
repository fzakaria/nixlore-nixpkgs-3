From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] yesod-persistent: add hspec-discover for 1.4.3
Date: Sun, 03 Jun 2018 16:55:45 +0000
Message-ID: <41420.patch.1a668f79b277@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420/commits/1a668f79b277f7e7d3a4bae93cc1234ce3b25a4b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 377adae1b31e..7c4330d74168 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1150,6 +1150,7 @@ self: super: {
   test-fixture = addTestToolDepend super.test-fixture self.hspec-discover;
   streaming-binary = addTestToolDepend super.streaming-binary self.hspec-discover;
   yesod-persistent = addTestToolDepend super.yesod-persistent self.hspec-discover;
+  yesod-persistent_1_4_3 = addTestToolDepend super.yesod-persistent_1_4_3 self.hspec-discover;
   wss-client = addTestToolDepend super.wss-client self.hspec-discover;
   word-trie = addTestToolDepend super.word-trie self.hspec-discover;
   woot = addTestToolDepend super.woot self.hspec-discover;
