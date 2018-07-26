From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Thu, 26 Jul 2018 21:06:39 +0000
Message-ID: <43976.c408235398@nixpkgs.nixlore.dev>
In-Reply-To: <43976@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#issuecomment-408235398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43976&attempt_id=dd1a0e08-a303-41fe-9127-bcc6c9c683b1)

Attempted: sieve-connect

Partial log (click to expand)
```
sed <"sieve-connect.pl" >"sieve-connect" "1s:/.*:`sh ./find-perl58.sh`:"
chmod +x "sieve-connect"
pod2man -n "sieve-connect" -c '' -d "`cat datefile`" -r "`cat versionfile`" "sieve-connect.pl" >"sieve-connect.1"
installing
post-installation fixup
gzipping man pages under /nix/store/jrgf9yr5l3wy20qmmnhpyq733s7gh8xv-sieve-connect-0.89/share/man/
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrgf9yr5l3wy20qmmnhpyq733s7gh8xv-sieve-connect-0.89/bin
patching script interpreter paths in /nix/store/jrgf9yr5l3wy20qmmnhpyq733s7gh8xv-sieve-connect-0.89
/nix/store/jrgf9yr5l3wy20qmmnhpyq733s7gh8xv-sieve-connect-0.89
```
