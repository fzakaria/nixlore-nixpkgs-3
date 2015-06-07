From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL: make libcap a propagated build input
Date: Sun, 07 Jun 2015 06:16:02 +0000
Message-ID: <8205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8205
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some packages that depend on SDL and are currently broken (on linux). In particular `SDL_image` and `SDL_stretch`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8205
base-commit: 944972ba4aa218d370f28014299b4dd742d661f9
