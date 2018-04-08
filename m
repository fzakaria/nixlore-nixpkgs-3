From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sun, 08 Apr 2018 03:45:29 +0000
Message-ID: <38592.c379517700@nixpkgs.nixlore.dev>
In-Reply-To: <38592@nixpkgs.nixlore.dev>
References: <38592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38592#issuecomment-379517700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38592&attempt_id=de08bd3e-3750-43c2-bbc7-c60bd3f43e77)

Attempted: automake

Partial log (click to expand)
```
 chmod +x '/nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1/share/automake-1.16/tap-driver.sh'
make[2]: Leaving directory '/tmp/nix-build-automake-1.16.1.drv-0/automake-1.16.1'
make[1]: Leaving directory '/tmp/nix-build-automake-1.16.1.drv-0/automake-1.16.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1
gzipping man pages under /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1/bin
checking for references to /tmp/nix-build-automake-1.16.1.drv-0 in /nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1...
/nix/store/jiqmw5sf5crwh8gc6fnc0g40xb7fpmhz-automake-1.16.1
```
