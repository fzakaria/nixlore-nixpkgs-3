From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.44 -> 5.45
Date: Wed, 23 May 2018 01:59:22 +0000
Message-ID: <40950.c391195965@nixpkgs.nixlore.dev>
In-Reply-To: <40950@nixpkgs.nixlore.dev>
References: <40950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40950#issuecomment-391195965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40950&attempt_id=895491a0-e787-4ebb-92a5-3b02ebccddba)

Attempted: stunnel

Partial log (click to expand)
```
*********************************************************
make[3]: Leaving directory '/private/tmp/nix-build-stunnel-5.45.drv-0/stunnel-5.45'
make[2]: Leaving directory '/private/tmp/nix-build-stunnel-5.45.drv-0/stunnel-5.45'
make[1]: Leaving directory '/private/tmp/nix-build-stunnel-5.45.drv-0/stunnel-5.45'
post-installation fixup
gzipping man pages under /nix/store/f6aff0kz47nvij9zhdv6pja1zdp3p9ni-stunnel-5.45/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6aff0kz47nvij9zhdv6pja1zdp3p9ni-stunnel-5.45/lib  /nix/store/f6aff0kz47nvij9zhdv6pja1zdp3p9ni-stunnel-5.45/bin
patching script interpreter paths in /nix/store/f6aff0kz47nvij9zhdv6pja1zdp3p9ni-stunnel-5.45
/nix/store/f6aff0kz47nvij9zhdv6pja1zdp3p9ni-stunnel-5.45
```
