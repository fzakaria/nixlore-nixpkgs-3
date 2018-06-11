From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Mon, 11 Jun 2018 18:47:17 +0000
Message-ID: <41840.c396346156@nixpkgs.nixlore.dev>
In-Reply-To: <41840@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#issuecomment-396346156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41840&attempt_id=23832021-80c5-4584-899b-55910f3f4b89)

Attempted: gshogi

Partial log (click to expand)
```
running build_ext
copying build/lib.linux-x86_64-3.6/gshogi/engine.cpython-36m-x86_64-linux-gnu.so -> gshogi
/build/source/gshogi/gamelist.py:20: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/r0lv3i2jiwxpg1d954761dwgg7q7qgx9-gshogi-0.5.1
```
