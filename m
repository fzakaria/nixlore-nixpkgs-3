From: "Aditya Manthramurthy" <aditya.mmy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.webby: mark unbroken
Date: Tue, 31 Dec 2019 02:34:28 +0000
Message-ID: <76726.patch.12d5809fc415@nixpkgs.nixlore.dev>
In-Reply-To: <76726@nixpkgs.nixlore.dev>
References: <76726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76726/commits/12d5809fc415769786773a0180f06de92b087e90
X-GitHub-Login: donatello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine now.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 5b6c04456ded..bad6e504604e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10105,7 +10105,6 @@ broken-packages:
   - WebBits
   - WebBits-Html
   - WebBits-multiplate
-  - webby
   - webcloud
   - WebCont
   - webcrank
