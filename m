From: "Robert Kreuzer" <robert.kreuzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] Mark icepeak and sqlite-simple as non-broken
Date: Fri, 20 Mar 2020 08:27:33 +0000
Message-ID: <82984.patch.1cef86101a20@nixpkgs.nixlore.dev>
In-Reply-To: <82984@nixpkgs.nixlore.dev>
References: <82984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82984/commits/1cef86101a202e4e1ebf92daedcabdd587b4b610
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 388c3672861a..983e9a1db47c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6418,7 +6418,6 @@ broken-packages:
   - iban
   - ical
   - iCalendar
-  - icepeak
   - IcoGrid
   - iconv-typed
   - ide-backend
@@ -9539,7 +9538,6 @@ broken-packages:
   - sql-simple-sqlite
   - sqlcipher
   - sqlite
-  - sqlite-simple
   - sqlite-simple-errors
   - sqlite-simple-typed
   - sqlvalue-list
