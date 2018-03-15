From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freenect: 0.5.5 -> 0.5.7, Enable Darwin
Date: Thu, 15 Mar 2018 03:36:48 +0000
Message-ID: <37033.c373250549@nixpkgs.nixlore.dev>
In-Reply-To: <37033@nixpkgs.nixlore.dev>
References: <37033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37033#issuecomment-373250549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37033&attempt_id=da3c7130-854b-48cb-86e1-7bb121292721)

Attempted: freenect

Partial log (click to expand)
```
shrinking /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/lib/libfreenect_sync.so.0.5.5
shrinking /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/lib/fakenect/libfakenect.so.0.5.5
shrinking /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/lib/libfreenect.so.0.5.5
gzipping man pages under /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/lib  /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/bin
patching script interpreter paths in /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7
/nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7/bin/fakenect: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7...
/nix/store/z33rm4l60idmn2jlmsvhw2pwmx3pv527-freenect-0.5.7
```
