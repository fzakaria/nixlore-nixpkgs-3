From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freenect: 0.5.5 -> 0.5.7, Enable Darwin
Date: Thu, 15 Mar 2018 03:36:54 +0000
Message-ID: <37033.c373250563@nixpkgs.nixlore.dev>
In-Reply-To: <37033@nixpkgs.nixlore.dev>
References: <37033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37033#issuecomment-373250563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37033&attempt_id=c76b8c96-e5b6-4003-a23a-608e14cfee92)

Attempted: freenect

Partial log (click to expand)
```
shrinking /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/lib/libfreenect_sync.so.0.5.5
shrinking /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/lib/fakenect/libfakenect.so.0.5.5
shrinking /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/lib/libfreenect.so.0.5.5
gzipping man pages under /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/lib  /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/bin
patching script interpreter paths in /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7
/nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7/bin/fakenect: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7...
/nix/store/6g9b1x58pvc4x2vdxvm7a1jv3v8i3j57-freenect-0.5.7
```
