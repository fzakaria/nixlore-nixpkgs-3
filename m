From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] tpm thePenguinMachine: add comment about possible source
Date: Tue, 08 Dec 2015 14:17:06 +0000
Message-ID: <11553.patch.6c7af844498f@nixpkgs.nixlore.dev>
In-Reply-To: <11553@nixpkgs.nixlore.dev>
References: <11553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11553/commits/6c7af844498f5dd8da81fd3e6374ecfce6f17ae8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/thePenguinMachine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/thePenguinMachine/default.nix b/pkgs/games/thePenguinMachine/default.nix
index 934b712fe121..6829c084ce9e 100644
--- a/pkgs/games/thePenguinMachine/default.nix
+++ b/pkgs/games/thePenguinMachine/default.nix
@@ -6,6 +6,9 @@ stdenv.mkDerivation {
 		url = http://www.migniot.com/matrix/projects/thepenguinmachine/ThePenguinMachine.tar.gz;
 		sha256 = "09ljks8vj75g00h3azc83yllbfsrxwmv1c9g32gylcmsshik0dqv";
 	};
+  # Perhaps the following source works? See http://tpm.seul.org/
+  # url = http://tpm.seul.org/TPM.tar.bz2;
+  # sha256 = "8fc2f2961a54005cd7f349dd859823addf05b01d0e3b3e83928b5b75460930fa";
 
   broken = true; # Not found
 
