From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sun, 08 Apr 2018 03:45:47 +0000
Message-ID: <38592.c379517713@nixpkgs.nixlore.dev>
In-Reply-To: <38592@nixpkgs.nixlore.dev>
References: <38592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38592#issuecomment-379517713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38592&attempt_id=2c6383a5-f83f-4d5a-be71-0b186b31a27b)

Attempted: automake

Partial log (click to expand)
```
 chmod +x '/nix/store/c52v1ij1s29icmh5kzlyyl8bjwfs9rya-automake-1.16.1/share/automake-1.16/tap-driver.sh'
make[2]: Leaving directory '/build/automake-1.16.1'
make[1]: Leaving directory '/build/automake-1.16.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c52v1ij1s29icmh5kzlyyl8bjwfs9rya-automake-1.16.1
gzipping man pages under /nix/store/c52v1ij1s29icmh5kzlyyl8bjwfs9rya-automake-1.16.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c52v1ij1s29icmh5kzlyyl8bjwfs9rya-automake-1.16.1/bin
checking for references to /build in /nix/store/c52v1ij1s29icmh5kzlyyl8bjwfs9rya-automake-1.16.1...
/nix/store/c52v1ij1s29icmh5kzlyyl8bjwfs9rya-automake-1.16.1
```
