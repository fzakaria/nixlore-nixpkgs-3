From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.0 -> 1.10.3
Date: Sat, 31 Mar 2018 10:40:28 +0000
Message-ID: <38202.c377683858@nixpkgs.nixlore.dev>
In-Reply-To: <38202@nixpkgs.nixlore.dev>
References: <38202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38202#issuecomment-377683858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38202&attempt_id=7ae18133-e8ee-4ad7-8323-3bd86bc01124)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/h8pwbpjg88axygjj65y4y7lbq2z0m5lp-libinput-1.10.3/libexec/libinput/libinput-measure-trackpoint-range: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python3"
/nix/store/h8pwbpjg88axygjj65y4y7lbq2z0m5lp-libinput-1.10.3/bin/libinput-list-devices: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/h8pwbpjg88axygjj65y4y7lbq2z0m5lp-libinput-1.10.3/bin/libinput-debug-events: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h8pwbpjg88axygjj65y4y7lbq2z0m5lp-libinput-1.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/l3aawm85vzh7f2j20cx1cqkq528m6aq1-libinput-1.10.3-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l3aawm85vzh7f2j20cx1cqkq528m6aq1-libinput-1.10.3-dev/lib
patching script interpreter paths in /nix/store/l3aawm85vzh7f2j20cx1cqkq528m6aq1-libinput-1.10.3-dev
checking for references to /build in /nix/store/l3aawm85vzh7f2j20cx1cqkq528m6aq1-libinput-1.10.3-dev...
/nix/store/h8pwbpjg88axygjj65y4y7lbq2z0m5lp-libinput-1.10.3
```
