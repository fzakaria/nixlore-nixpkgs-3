From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Fri, 30 Mar 2018 19:31:49 +0000
Message-ID: <38147.c377603724@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-377603724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38147&attempt_id=72721b78-f878-4e78-8368-871c1a548adb)

Attempted: kmsxx, python27Packages.kmsxx, python36Packages.kmsxx

Partial log (click to expand)
```
checking for references to /build in /nix/store/fsd34vg01nzk646ajv565szdliikfdp8-kmsxx-2017-10-10...
shrinking /nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10/lib/python3.6/site-packages/pykms/pykms.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10/lib  /nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10
checking for references to /build in /nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10...
/nix/store/jl60fb888fzy3czs935i656ibi2iz4pb-kmsxx-2017-10-10
/nix/store/fsd34vg01nzk646ajv565szdliikfdp8-kmsxx-2017-10-10
/nix/store/7fjjkp411xvwlzg8dzmbggvbv7hxb99y-kmsxx-2017-10-10
```
