From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 0.7.0 -> 1.0.0
Date: Thu, 11 Oct 2018 21:08:19 +0000
Message-ID: <48231.c429119147@nixpkgs.nixlore.dev>
In-Reply-To: <48231@nixpkgs.nixlore.dev>
References: <48231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48231#issuecomment-429119147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48231&attempt_id=f1971365-570f-4bbf-821c-9e186649d132)

Attempted: yubikey-manager

Partial log (click to expand)
```
Successfully installed yubikey-manager-1.0.0
/build/yubikey-manager-1.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0/lib  /nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0/bin
patching script interpreter paths in /nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0
checking for references to /build in /nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0...
wrapping `/nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0/bin/ykman'...
/nix/store/6izamfvzsjn06l6sp2rgxl9iq6r7s036-python2.7-yubikey-manager-1.0.0
```
