From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-personalization: 1.18.1 -> 1.19.0
Date: Thu, 26 Apr 2018 03:57:39 +0000
Message-ID: <39519.c384505536@nixpkgs.nixlore.dev>
In-Reply-To: <39519@nixpkgs.nixlore.dev>
References: <39519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39519#issuecomment-384505536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39519&attempt_id=bd357117-b9c7-4117-a204-3b89f4974772)

Attempted: yubikey-personalization

Partial log (click to expand)
```
shrinking /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/bin/ykinfo
shrinking /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/bin/ykchalresp
shrinking /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/bin/ykpersonalize
shrinking /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/lib/libykpers-1.so.1.19.0
gzipping man pages under /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/lib  /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0/bin
patching script interpreter paths in /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0
checking for references to /build in /nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0...
/nix/store/7axd8ndrzyci9pr5iz2v6idv02945ipz-yubikey-personalization-1.19.0
```
