From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Xmobar 0.22
Date: Sat, 11 Oct 2014 10:55:25 +0000
Message-ID: <4473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4473
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires mtl 2.2, so I moved it to all-packages and gave it that... Also disabled testing because doctest (used by distributive) uses the GHC API.

Is there a better way?

CC @peti @rejuvyesh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4473
base-commit: 650940185b459ff0d9e5a951e0fa93014453dd4b
