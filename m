From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 21.0.2 -> 21.0.3
Date: Fri, 09 Mar 2018 12:08:54 +0000
Message-ID: <36632.c371795792@nixpkgs.nixlore.dev>
In-Reply-To: <36632@nixpkgs.nixlore.dev>
References: <36632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36632#issuecomment-371795792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36632&attempt_id=9f1763aa-e2c7-4299-b9bc-419f34f94022)

Partial log (click to expand)
```
/nix/store/xafglpzf5wld06k3dhvbyn98h5mzdw6j-ffmpeg-3.4.2-dev/include/libavformat/avformat.h:893:21: note: declared here
     AVCodecContext *codec;
                     ^~~~~
[ 27%] Linking C executable ffmpeg-mux
[ 27%] Built target ffmpeg-mux
[ 27%] Linking C shared library libobsglad.so
[ 27%] Built target glad
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/rhyj5ccvjv0knr1ib6n4b1sp2sz2158v-obs-studio-21.0.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/rhyj5ccvjv0knr1ib6n4b1sp2sz2158v-obs-studio-21.0.3.drv' failed
```
