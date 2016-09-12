From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mumble: fix failing vm tests
Date: Mon, 12 Sep 2016 21:16:26 +0000
Message-ID: <18545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18545
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modify tests to not fail if the event handlers are registered too slowly or if the wrong window is in focus.

Tested on Nixos 32 bit.

@domenkozar This fixes the build error for nixos.tests.mumble.i686-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18545
base-commit: f11be0f067679f9e07b97e5b7db7201f4bbe8917
