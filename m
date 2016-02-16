From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inkscape: add numpy to runtime path
Date: Tue, 16 Feb 2016 20:53:29 +0000
Message-ID: <13050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13050
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixes at least one plugin, depending on numpy. Also, pyxml is instantiated with the same python interpreter as the one used in inkscape.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13050
base-commit: fc85f1beedffe55925484747944873fab59f9a06
