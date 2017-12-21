From: "samvher" <samvherwaarden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idris-modules: remove "you" from README.md
Date: Thu, 21 Dec 2017 08:05:49 +0000
Message-ID: <32925.patch.f576ce8b065d@nixpkgs.nixlore.dev>
In-Reply-To: <32925@nixpkgs.nixlore.dev>
References: <32925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32925/commits/f576ce8b065dbc36b05bf8bd889fe4ca66173a6d
X-GitHub-Login: samvher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/README.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/idris-modules/README.md b/pkgs/development/idris-modules/README.md
index 361ca7fb756f..9cd7496d0a6b 100644
--- a/pkgs/development/idris-modules/README.md
+++ b/pkgs/development/idris-modules/README.md
@@ -38,8 +38,8 @@ Bundle idris together with a list of packages. Example usage:
 
     $ nix-shell -p "idrisPackages.with-packages [ idrisPackages.lightyear ]"
 
-Note that you still have to explicitly make the packages available to
-idris when you run the interpreter, so to make lightyear accessible you
-would start idris with the following command:
+Note that it's still necessary to explicitly make the packages available to
+idris when running the interpreter, i.e. to make lightyear accessible,
+start idris with the following command:
 
     $ idris -p lightyear
