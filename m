From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sat, 31 Mar 2018 20:03:40 +0000
Message-ID: <38251.c377719489@nixpkgs.nixlore.dev>
In-Reply-To: <38251@nixpkgs.nixlore.dev>
References: <38251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38251#issuecomment-377719489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38251&attempt_id=830d4025-37bd-40e7-8962-18dc1c94c8ec)

Attempted: automake

Partial log (click to expand)
```
 chmod +x '/nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1/share/automake-1.16/tap-driver.sh'
make[2]: Leaving directory '/build/automake-1.16.1'
make[1]: Leaving directory '/build/automake-1.16.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1
gzipping man pages under /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1/bin
checking for references to /build in /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1...
/nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1
```
