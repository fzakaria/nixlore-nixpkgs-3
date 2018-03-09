From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 00:11:40 +0000
Message-ID: <36583.c371669304@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#issuecomment-371669304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36583&attempt_id=a8c5ff59-cc43-4bf9-9376-a8b8aec063c4)

Partial log (click to expand)
```
shrinking /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12/lib/libavutil.so.54.3.0
shrinking /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12/lib/libavcodec.so.56.1.0
shrinking /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12/lib/libswscale.so.3.0.0
shrinking /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12/lib/libavdevice.so.55.0.0
shrinking /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12/lib/libavformat.so.56.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12/lib 
patching script interpreter paths in /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12
checking for references to /tmp/nix-build-libav-11.12.drv-0 in /nix/store/mprmpvav9imdj0lk0q6ychip2k7x23rb-libav-11.12...
/nix/store/npfki5l5f8r3h19k7d38zlr5c5f8199i-libav-11.12-bin
```
