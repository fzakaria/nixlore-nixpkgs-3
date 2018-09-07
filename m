From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-tools: 2.10.4 -> 2.10.5
Date: Fri, 07 Sep 2018 00:15:14 +0000
Message-ID: <46238.c419280868@nixpkgs.nixlore.dev>
In-Reply-To: <46238@nixpkgs.nixlore.dev>
References: <46238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46238#issuecomment-419280868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46238&attempt_id=c2e7e69f-fc83-45a5-907e-de7481b6979c)

Attempted: lttng-tools

Partial log (click to expand)
```
shrinking /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/bin/lttng-relayd
shrinking /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/bin/lttng-crash
shrinking /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/bin/lttng
shrinking /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/lib/lttng/libexec/lttng-consumerd
shrinking /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/lib/liblttng-ctl.so.0.0.0
gzipping man pages under /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/lib  /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5/bin
patching script interpreter paths in /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5
checking for references to /build in /nix/store/xkvivz79nhgqlkvb2gz3x51k93rxmd49-lttng-tools-2.10.5...
```
