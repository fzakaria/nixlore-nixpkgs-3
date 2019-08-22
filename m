From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Format args at top of file as @timokau likes
Date: Thu, 22 Aug 2019 06:35:51 +0000
Message-ID: <67233.patch.e1de8a6aaa36@nixpkgs.nixlore.dev>
In-Reply-To: <67233@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233/commits/e1de8a6aaa368f5e6ab79202d31f1f93191a1096
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/stig/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index f8de2b0446e7..8799759c712f 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -1,4 +1,7 @@
-{ lib, fetchFromGitHub, python }:
+{ lib
+, fetchFromGitHub
+, python
+}:
 
 with python.pkgs; buildPythonApplication rec {
   pname = "stig";
