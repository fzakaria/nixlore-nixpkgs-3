From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.ppx-variants-conv : add variantslib in propagatedBuildInputs
Date: Tue, 11 Oct 2016 11:29:12 +0000
Message-ID: <19446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19446
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.ppx-variants-conv builds fine without variantslib, but
can't be used without, so it makes sense to have it in propagatedBuildInputs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19446
base-commit: f1b9de38037ecc7019ab7c0da8629460cfd1eec3
