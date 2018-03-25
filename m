From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitpicks
Date: Sun, 25 Mar 2018 12:41:22 +0000
Message-ID: <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
In-Reply-To: <37762@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762/commits/f716e4a7d032e115ccfce840c3d884d165315857
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdbscan/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index 03a812b44d05..3d57ff371666 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -5,7 +5,6 @@
 , nose
 , scipy
 , scikitlearn
-, pythonOlder
 , fetchPypi
 }:
 
