From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tornado: fix breakage from a5b17ec
Date: Mon, 04 May 2015 07:38:37 +0000
Message-ID: <7683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7683
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tornado 4.x now depends on certifi
add tornado 3.2.2 back for packages not compatible with 4.x

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7683
base-commit: 65775f9a0e2064c1eabd94e0c69694533fbab80b
