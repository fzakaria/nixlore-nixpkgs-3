From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 0.7.0 -> 1.0.0
Date: Thu, 11 Oct 2018 21:08:17 +0000
Message-ID: <48231.c429119132@nixpkgs.nixlore.dev>
In-Reply-To: <48231@nixpkgs.nixlore.dev>
References: <48231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48231#issuecomment-429119132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48231&attempt_id=39d76980-2ddf-4dd2-b565-db04cb0c4bca)

Attempted: yubikey-manager

Partial log (click to expand)
```
Successfully installed yubikey-manager-1.0.0
/build/yubikey-manager-1.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0/lib  /nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0/bin
patching script interpreter paths in /nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0
checking for references to /build in /nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0...
wrapping `/nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0/bin/ykman'...
/nix/store/jmg6v64inwcx10fjh9fkrhymnmbn5s64-python2.7-yubikey-manager-1.0.0
```
