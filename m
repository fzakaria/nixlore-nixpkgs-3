From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove Java 7 and Java 9, bootstrap JDK 10 via JDK 10
Date: Fri, 30 Mar 2018 16:37:28 +0000
Message-ID: <38097.c377565262@nixpkgs.nixlore.dev>
In-Reply-To: <38097@nixpkgs.nixlore.dev>
References: <38097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38097#issuecomment-377565262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38097&attempt_id=0079a0b6-6165-4591-8819-14a3e5358ed9)

Attempted: openjdk8

Partial log (click to expand)
```
shrinking /nix/store/nqkgz6s57fpjgsmwch9ghijck5nf9gn5-openjdk-8u172b02-jre/lib/openjdk/jre/lib/amd64/libsctp.so
shrinking /nix/store/nqkgz6s57fpjgsmwch9ghijck5nf9gn5-openjdk-8u172b02-jre/lib/openjdk/jre/lib/amd64/liblcms.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nqkgz6s57fpjgsmwch9ghijck5nf9gn5-openjdk-8u172b02-jre/lib  /nix/store/nqkgz6s57fpjgsmwch9ghijck5nf9gn5-openjdk-8u172b02-jre/bin
patching script interpreter paths in /nix/store/nqkgz6s57fpjgsmwch9ghijck5nf9gn5-openjdk-8u172b02-jre
checking for references to /build in /nix/store/nqkgz6s57fpjgsmwch9ghijck5nf9gn5-openjdk-8u172b02-jre...
not an ELF executable
not an ELF executable
not an ELF executable
/nix/store/xpjj0j2r340rf2mk6pj5y90l0rsxy968-openjdk-8u172b02
```
