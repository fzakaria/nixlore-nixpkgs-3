From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
Date: Mon, 21 Oct 2019 23:19:43 +0000
Message-ID: <71598.patch.f8713e8cab7c@nixpkgs.nixlore.dev>
In-Reply-To: <71598@nixpkgs.nixlore.dev>
References: <71598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71598/commits/f8713e8cab7ccef4d68c63f9300812ac1a76a94d
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
index 0d97a0f7d00e..92471c6c3d0f 100644
--- a/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, sphinx
 }:
 
 buildPythonPackage rec {
