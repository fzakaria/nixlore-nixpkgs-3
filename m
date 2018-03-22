From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.perlldap: init at 0.65
Date: Thu, 22 Mar 2018 11:55:46 +0000
Message-ID: <37603.c375278571@nixpkgs.nixlore.dev>
In-Reply-To: <37603@nixpkgs.nixlore.dev>
References: <37603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37603#issuecomment-375278571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37603&attempt_id=a8bbdf3b-3db1-41f9-b9eb-7a54cc94c33b)

Attempted: smbldaptools, lbdb, openxpki, smokeping, john

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-smokeping-2.6.11.drv-0/smokeping-2.6.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11
gzipping man pages under /nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11/lib  /nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11/bin
patching script interpreter paths in /nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11
/nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11/htdocs/smokeping.fcgi: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-smokeping-2.6.11.drv-0 in /nix/store/wn0c3qsvz5bdzmgvq4dbm3hr8gxz6brp-smokeping-2.6.11...
error: build of ‘/nix/store/24nm0gdkj6jh2ndchr8axly0qwh7nid9-perl-openxpki-git20150807.drv’ failed
```
