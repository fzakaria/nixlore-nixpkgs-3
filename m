From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 17:48:15 +0000
Message-ID: <47778.c426731908@nixpkgs.nixlore.dev>
In-Reply-To: <47778@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#issuecomment-426731908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47778&attempt_id=627c2fd2-0bee-4186-9ed5-fa098df4c682)

Attempted: j

Partial log (click to expand)
```
./build_all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
building  /build/bld/j64/bin/jconsole
output in /build/bld/j64/bin/build_jconsole.txt
/build/source/jsrc/jeload.c:214:3: warning: ignoring return value of 'getcwd', declared with attribute warn_unused_result [-Wunused-result]
building  /build/bld/j64/bin/libj.so
output in /build/bld/j64/bin/build_libj.so.txt
gcc: error: unrecognized command line option '-mavx'
cp: cannot stat 'libj.so': No such file or directory
builder for '/nix/store/k77vgsq0gdv0zrwryq79v3cmgvljs8sj-j-807.drv' failed with exit code 1
error: build of '/nix/store/k77vgsq0gdv0zrwryq79v3cmgvljs8sj-j-807.drv' failed
```
