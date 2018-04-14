From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extundelete: fix build with e2fsprogs 1.44
Date: Sat, 14 Apr 2018 23:57:04 +0000
Message-ID: <38954.c381369119@nixpkgs.nixlore.dev>
In-Reply-To: <38954@nixpkgs.nixlore.dev>
References: <38954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38954#issuecomment-381369119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38954&attempt_id=80397802-c03c-4baf-b78d-845376eba768)

Attempted: extundelete

Partial log (click to expand)
```
Making install in src
  /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c extundelete '/nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4/bin'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4
shrinking /nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4/bin/extundelete
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4/bin 
patching script interpreter paths in /nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4
checking for references to /build in /nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4...
/nix/store/jayndzmal4blf9j53q2yh0621cwwwkky-extundelete-0.2.4
```
