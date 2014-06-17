From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Tue, 17 Jun 2014 19:06:20 +0000
Message-ID: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we currently grep through the package tree, many of the license fields are using strings. Perhaps it'd be worth-while to run sed over the tree to substitute the obvious fields with `licenses.…` equivalents.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2999
