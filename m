From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] wip
Date: Wed, 24 Oct 2018 17:26:17 +0000
Message-ID: <49055.patch.a39c3e4f4419@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/a39c3e4f4419e174dacc74603ff08bbc3146c3ff
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index ded3f377c191..9b7c2a4230f8 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -55,7 +55,7 @@ pwd
 cat nix_run_setup
   '';
 
-  installCheckPhase = attrs.checkPhase or ''
+  installCheckPhase = ''
     runHook preCheck
     ${python.interpreter} setup.py test
     runHook postCheck
