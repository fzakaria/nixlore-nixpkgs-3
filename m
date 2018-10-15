From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 03:20:53 +0000
Message-ID: <43133.c429696774@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429696774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43133&attempt_id=e4caae9b-a652-4b1f-ad19-ffe112398334)

Attempted: gsignond, libgsignon-glib, gsignondPlugins.sasl, gsignondPlugins.oauth, gsignondPlugins.lastfm, gsignondPlugins.mail, signond, libsignon-glib

Partial log (click to expand)
```
In file included from ../tests/check_signon.c:36:0:
../libsignon-glib/signon-errors.h:31:10: fatal error: libsignon-glib/signon-enum-types.h: No such file or directory
 #include <libsignon-glib/signon-enum-types.h>
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[8/29] Generating signon-enum-types.h with a meson_exe.py custom command.
[9/29] Generating signon-enum-types.c with a meson_exe.py custom command.
ninja: build stopped: subcommand failed.
builder for '/nix/store/1vl7dm59g8rpv6b4yih1xjry0qxfkpry-libsignon-glib-2.0.drv' failed with exit code 1
error: build of '/nix/store/1vl7dm59g8rpv6b4yih1xjry0qxfkpry-libsignon-glib-2.0.drv' failed
```
