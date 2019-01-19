From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway-beta: swayidle/swaylock are split out packages
Date: Sat, 19 Jan 2019 03:01:35 +0000
Message-ID: <54297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54297
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
See these for some reference:
* swayidle: https://github.com/colemickens/nixpkgs-wayland/pull/68
* swaylock: https://github.com/colemickens/nixpkgs-wayland/pull/78

Sway has split `swaylock` and `swayidle` into separate packages. We should probably add package definitions and add them to the `sway-beta` module at the next Sway release.

cc: @primeos @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54297
