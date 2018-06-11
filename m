From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2018-03-10 -> 2018-06-12
Date: Mon, 11 Jun 2018 14:18:54 +0000
Message-ID: <41818.c396259921@nixpkgs.nixlore.dev>
In-Reply-To: <41818@nixpkgs.nixlore.dev>
References: <41818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41818#issuecomment-396259921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41818&attempt_id=787b508d-1061-4049-b4da-7e317c4905a8)

Attempted: kicad-unstable

Partial log (click to expand)
```
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.pyshell-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.pycrust-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.pyalamode-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.pyalacarte-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.img2xpm-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.img2py-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.img2png-wrapped'...
wrapping `/nix/store/mbf8h16hnq0kv864cn7i812f2gqj29m2-python2.7-wxPython-3.0.2.0/bin/.helpviewer-wrapped'...
cannot build derivation '/nix/store/91dmfbvgl8jj3zxk0qswsfm4zbs4vh9s-kicad-unstable-2018-06-10.drv': 2 dependencies couldn't be built
error: build of '/nix/store/91dmfbvgl8jj3zxk0qswsfm4zbs4vh9s-kicad-unstable-2018-06-10.drv' failed
```
