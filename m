From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: port to qt5
Date: Fri, 04 May 2018 15:36:13 +0000
Message-ID: <39974.c386639588@nixpkgs.nixlore.dev>
In-Reply-To: <39974@nixpkgs.nixlore.dev>
References: <39974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39974#issuecomment-386639588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39974&attempt_id=2a59df5d-4e14-46e5-b224-3daed7b87f51)

Attempted: simplescreenrecorder

Partial log (click to expand)
```
shrinking /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10/bin/simplescreenrecorder
shrinking /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10/lib/libssr-glinject.so
gzipping man pages under /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10/lib  /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10/bin
patching script interpreter paths in /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10
/nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10/bin/ssr-glinject: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10...
postPatchMkspecs
/nix/store/hdizf4c7rw4d6yrw4yqq1l3x2z29hws4-simplescreenrecorder-0.3.10
```
