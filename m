From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agedu: 20180522.5b12791 -> 20180918.80c7beb
Date: Sun, 23 Sep 2018 20:38:25 +0000
Message-ID: <47231.c423846124@nixpkgs.nixlore.dev>
In-Reply-To: <47231@nixpkgs.nixlore.dev>
References: <47231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47231#issuecomment-423846124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47231&attempt_id=68181cd2-1606-4321-aca3-c0609c90b05b)

Attempted: agedu

Partial log (click to expand)
```
make[1]: Leaving directory '/build/agedu-80c7beb'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb
shrinking /nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb/bin/agedu
gzipping man pages under /nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb/bin
patching script interpreter paths in /nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb
checking for references to /build in /nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb...
/nix/store/r4nmcsaxxwv0fhvncx6yzh28fnsjzyz0-agedu-20180918.80c7beb
```
