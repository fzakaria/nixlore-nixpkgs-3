From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-settings-daemon: 1.20.3 -> 1.21.0
Date: Sun, 08 Jul 2018 05:45:28 +0000
Message-ID: <43177.c403264286@nixpkgs.nixlore.dev>
In-Reply-To: <43177@nixpkgs.nixlore.dev>
References: <43177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43177#issuecomment-403264286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43177&attempt_id=d9e21a43-a488-4e4a-b290-6fc84c02ce2a)

Attempted: mate.mate-settings-daemon

Partial log (click to expand)
```
shrinking /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/lib/mate-settings-daemon/liba11y-keyboard.so
shrinking /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/libexec/.mate-settings-daemon-wrapped
shrinking /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/libexec/.msd-datetime-mechanism-wrapped
shrinking /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/libexec/.msd-locate-pointer-wrapped
gzipping man pages under /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/lib  /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0/libexec
patching script interpreter paths in /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0
checking for references to /build in /nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0...
/nix/store/kffjs3hwy1f2n2mzh18v6ksfxqcygb3y-mate-settings-daemon-1.21.0
```
