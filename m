From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 12:37:48 +0000
Message-ID: <37995.c376871238@nixpkgs.nixlore.dev>
In-Reply-To: <37995@nixpkgs.nixlore.dev>
References: <37995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37995#issuecomment-376871238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37995&attempt_id=7af0c832-0f68-429b-a466-78b0182399fe)

Attempted: mate.libmatekbd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1
shrinking /nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1/lib/libmatekbd.so.4.2.0
shrinking /nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1/lib/libmatekbdui.so.4.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1/lib
patching script interpreter paths in /nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1
checking for references to /build in /nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1...
/nix/store/7yyvmf3778x5640iysl4hsgzw8jv04ms-libmatekbd-1.20.1
```
