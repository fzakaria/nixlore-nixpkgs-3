From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] Update python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:17 +0000
Message-ID: <76734.patch.ef2a18492278@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/ef2a18492278a6135b3443aa46225f05af477f8d
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python_gettingStarted.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
index b3353e41e2fd..667451e11778 100644
--- a/doc/languages-frameworks/python_gettingStarted.md
+++ b/doc/languages-frameworks/python_gettingStarted.md
@@ -50,6 +50,6 @@ stdenv.mkDerivation {
   '';
 }
 ```
-
-6. In `requirements.txt` list whatever python modules e.g. matplotlib, pandas
-7. Therefore you could look for packages e.g. numpy `$ nix-env -qa '.*numpy.*'`
+6. run it `$ nix-shell how_u_called_it.nix`
+7. In `requirements.txt` list whatever python modules e.g. matplotlib, pandas
+8. Therefore you could look for packages e.g. numpy `$ nix-env -qa '.*numpy.*'`
