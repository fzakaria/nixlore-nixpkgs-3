From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jc: fix formatting
Date: Mon, 04 May 2020 08:13:58 +0000
Message-ID: <86738.patch.8de2754ad22e@nixpkgs.nixlore.dev>
In-Reply-To: <86738@nixpkgs.nixlore.dev>
References: <86738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86738/commits/8de2754ad22e091415bb4edbca287365ffcfd67d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
index 9ade29bece1b..ce43eb8206f6 100644
--- a/pkgs/development/python-modules/jc/default.nix
+++ b/pkgs/development/python-modules/jc/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , buildPythonPackage
-, fetchPypi,
-  ruamel_yaml
+, fetchPypi
+, ruamel_yaml
 , ifconfig-parser
 , xmltodict
 , isPy27
