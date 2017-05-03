From: "Stefan Lau" <github@stefanlau.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustRegistry: 2017-04-13 -> 2017-05-03
Date: Wed, 03 May 2017 20:00:07 +0000
Message-ID: <25488.patch.03c519b2e258@nixpkgs.nixlore.dev>
In-Reply-To: <25488@nixpkgs.nixlore.dev>
References: <25488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25488/commits/03c519b2e258d6fb6fc6d685c945fc2661a60cae
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 7f866f69660c..4e57368fa1e6 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,9 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2017-04-13";
-  rev = "5758a926a647716bd650978ad53aeb4a0c5f9b45";
-  sha256 = "1fnwh62k8fbflciv1qg3r9fsqn1xy72flyv15ii3mpja2vqzkdi2";
+  version = "2017-05-03";
+  rev = "dbc41da97da0a504d83af656b5d354ab5cf033e6";
+  sha256 = "1kmy0hr155gcmilvwaj4ak5ppszrympyia7zxwhfihh00mip7xkb";
 
   src = fetchFromGitHub {
       inherit rev;
