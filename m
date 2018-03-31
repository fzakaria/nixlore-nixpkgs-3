From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sat, 31 Mar 2018 20:04:07 +0000
Message-ID: <38251.c377719512@nixpkgs.nixlore.dev>
In-Reply-To: <38251@nixpkgs.nixlore.dev>
References: <38251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38251#issuecomment-377719512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38251&attempt_id=f9e14c71-cfcf-4cdd-acb9-f700d537efdb)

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
