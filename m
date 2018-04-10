From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Tue, 10 Apr 2018 14:15:25 +0000
Message-ID: <38684.c380114969@nixpkgs.nixlore.dev>
In-Reply-To: <38684@nixpkgs.nixlore.dev>
References: <38684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38684#issuecomment-380114969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38684&attempt_id=4a450a77-0866-4147-ac6a-79146fed4242)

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
