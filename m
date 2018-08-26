From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.0.0 -> 2.1.3
Date: Sun, 26 Aug 2018 13:10:57 +0000
Message-ID: <45646.c416037977@nixpkgs.nixlore.dev>
In-Reply-To: <45646@nixpkgs.nixlore.dev>
References: <45646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45646#issuecomment-416037977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45646&attempt_id=113d225e-b212-483b-9c51-1fb637af2c47)

Attempted: mixxx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3
shrinking /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3/lib/mixxx/plugins/soundsource/libsoundsourcem4a.so
shrinking /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3/lib/mixxx/plugins/vamp/libmixxxminimal.so
shrinking /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3/bin/mixxx
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3/lib  /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3/bin
patching script interpreter paths in /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3
checking for references to /build in /nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3...
/nix/store/6yyy2my5r0alrbn2lyzqvb421xasgvdq-mixxx-2.1.3
```
