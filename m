From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] rubocop: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:08 +0000
Message-ID: <527421.patch.a367fa368721@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/a367fa36872151c003e9248e3610436f77a1108a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb85b7351a95..7c8a19de5bbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2459,7 +2459,7 @@ with pkgs;
 
   rpatool = with python3Packages; toPythonApplication rpatool;
 
-  rubocop = rubyPackages.rubocop;
+  rubocop = rubyPackages_3_4.rubocop;
 
   ruby-lsp = rubyPackages.ruby-lsp;
 
