From: "shiftypenguin" <shiftypenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox lacks /share/applications/
Date: Thu, 10 Dec 2015 00:34:49 +0000
Message-ID: <11588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11588
X-GitHub-Login: shiftypenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed firefox via nix-env, both root and otherwise, and it doesn't put a /share/applications/ in its /nix/store/_firefox_/ directory. GUI apps usually put a .desktop file there so DEs can display the apps.

Edit: same is true for ESR version

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11588
