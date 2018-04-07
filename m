From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail: 5.5 -> 5.6
Date: Sat, 07 Apr 2018 21:48:39 +0000
Message-ID: <38570.c379501623@nixpkgs.nixlore.dev>
In-Reply-To: <38570@nixpkgs.nixlore.dev>
References: <38570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38570#issuecomment-379501623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38570&attempt_id=c51f7c7f-4927-4f22-bcfe-1dbc79b8caab)

Attempted: getmail

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/lib  /nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/bin
patching script interpreter paths in /nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6
checking for references to /build in /nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6...
wrapping `/nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/bin/getmail'...
wrapping `/nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/bin/getmail-gmail-xoauth-tokens'...
wrapping `/nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/bin/getmail_fetch'...
wrapping `/nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/bin/getmail_maildir'...
wrapping `/nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6/bin/getmail_mbox'...
/nix/store/axlsvr7i6rhgmxgh8sk2w7yj0ksxy3ds-getmail-5.6
```
