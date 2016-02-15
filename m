From: "Pamelloes" <Pamelloes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Darwin Fixes for Mesa and Freeglut
Date: Mon, 15 Feb 2016 20:42:48 +0000
Message-ID: <13014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13014
X-GitHub-Login: Pamelloes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made OpenGL a propagated dependency for mesa on darwin (fixes a host of building errors, especially in haskell pacakges). Also fixed freeglut on darwin.

Signed-off-by: Pamelloes pamelloes@gmail.com

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13014
base-commit: 9200a624257c3426921a81e1852075106f571c43
