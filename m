From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 04:18:26 +0000
Message-ID: <43754.c414544853@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414544853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=0e2abd0e-27e0-4178-865d-627397cd813d)

Attempted: darktable

Partial log (click to expand)
```
shrinking /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/lib/darktable/views/libslideshow.so
shrinking /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/lib/darktable/views/liblighttable.so
shrinking /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/lib/darktable/views/libdarkroom.so
shrinking /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/lib/darktable/libdarktable.so
gzipping man pages under /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/lib  /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4/bin
patching script interpreter paths in /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4
checking for references to /build in /nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4...
/nix/store/flzxm2iwzvamlks7f78lljaysvwlqd3v-darktable-2.4.4
```
