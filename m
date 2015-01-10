From: "Maurizio De Santis" <desantis.maurizio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby: update RVM patchsets
Date: Sat, 10 Jan 2015 18:27:38 +0000
Message-ID: <5696.patch.369f04ac96cd@nixpkgs.nixlore.dev>
In-Reply-To: <5696@nixpkgs.nixlore.dev>
References: <5696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5696/commits/369f04ac96cd13ea489cb8389b676bfd99fa154f
X-GitHub-Login: mdesantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/rvm-patchsets.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/rvm-patchsets.nix b/pkgs/development/interpreters/ruby/rvm-patchsets.nix
index da1328fd948c..7685bafddc94 100644
--- a/pkgs/development/interpreters/ruby/rvm-patchsets.nix
+++ b/pkgs/development/interpreters/ruby/rvm-patchsets.nix
@@ -3,6 +3,6 @@
 fetchFromGitHub {
   owner  = "skaes";
   repo   = "rvm-patchsets";
-  rev    = "fb6b427f71e756900184d1b6eaeb10245ec8405a";
-  sha256 = "10k7p3nymj7y5a0az8v1aks2w5w190zfqv9kiiafcx0a3qfswnck";
+  rev    = "da2e5b4d81e18154befef1448e037b844cb5a326";
+  sha256 = "0fslnkpirgsm7gjd6g194vd24i3y7kl0ihbq5gr94cgvdzzjgad0";
 }
