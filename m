From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepathy-gabble: fix source URL
Date: Fri, 23 Mar 2018 15:49:38 +0000
Message-ID: <37702.c375710417@nixpkgs.nixlore.dev>
In-Reply-To: <37702@nixpkgs.nixlore.dev>
References: <37702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37702#issuecomment-375710417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37702&attempt_id=3fff56d2-6b6b-4015-ad49-99bcc87e1c15)

Attempted: telepathy-gabble

Partial log (click to expand)
```
shrinking /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/lib/telepathy/gabble-0/plugins/libconsole.so
shrinking /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/lib/telepathy/gabble-0/plugins/libgateways.so
shrinking /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/libexec/telepathy-gabble
gzipping man pages under /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/lib  /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/libexec  /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/bin
patching script interpreter paths in /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3
/nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3/bin/telepathy-gabble-xmpp-console: interpreter directive changed from "/usr/bin/env python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
checking for references to /build in /nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3...
/nix/store/lrz9l14p3la16xffc8c3r283b9wfkljf-telepathy-gabble-0.18.3
```
