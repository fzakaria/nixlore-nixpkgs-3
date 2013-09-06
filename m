From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beret: Fix build on darwin
Date: Fri, 06 Sep 2013 01:48:54 +0000
Message-ID: <923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/923
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes http://hydra.nixos.org/build/5677943

Also fixes `pulseaudio` and `SDL` on darwin, so probably fixes a bunch of other stuff

---
GitHub: https://github.com/NixOS/nixpkgs/pull/923
base-commit: 38d54cfc211e2463874cb82d0a6c83a2fb1cb5a3
