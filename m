From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] Update python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:18 +0000
Message-ID: <76734.patch.d9c839ce12b3@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/d9c839ce12b33b76a197163c00f5ef0257c0911d
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python_gettingStarted.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
index 667451e11778..8a370701264c 100644
--- a/doc/languages-frameworks/python_gettingStarted.md
+++ b/doc/languages-frameworks/python_gettingStarted.md
@@ -53,3 +53,5 @@ stdenv.mkDerivation {
 6. run it `$ nix-shell how_u_called_it.nix`
 7. In `requirements.txt` list whatever python modules e.g. matplotlib, pandas
 8. Therefore you could look for packages e.g. numpy `$ nix-env -qa '.*numpy.*'`
+9. Exit `$ nix-shell` like Ctrl+D or type `$ exit`.
+10. Now u should be ready to have an easy imperativ venv
