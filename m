From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 2016-05-27 -> 2018-08-14
Date: Thu, 29 Mar 2018 10:34:31 +0000
Message-ID: <38033.c377194591@nixpkgs.nixlore.dev>
In-Reply-To: <38033@nixpkgs.nixlore.dev>
References: <38033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38033#issuecomment-377194591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38033&attempt_id=b4703970-fbdc-435c-9e0b-a639d06b5596)

Attempted: squeezelite

Partial log (click to expand)
```
gcc main.o slimproto.o buffer.o stream.o utils.o output.o output_alsa.o output_pa.o output_stdout.o output_pack.o decode.o flac.o pcm.o mad.o vorbis.o faad.o mpg.o -lasound -lpthread -lm -lrt -ldl -o squeezelite
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7rlbfycapn8y4ydd3a2rj751mg0ixpk7-squeezelite-git-2017-12-20
shrinking /nix/store/7rlbfycapn8y4ydd3a2rj751mg0ixpk7-squeezelite-git-2017-12-20/bin/squeezelite
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rlbfycapn8y4ydd3a2rj751mg0ixpk7-squeezelite-git-2017-12-20/bin
patching script interpreter paths in /nix/store/7rlbfycapn8y4ydd3a2rj751mg0ixpk7-squeezelite-git-2017-12-20
checking for references to /build in /nix/store/7rlbfycapn8y4ydd3a2rj751mg0ixpk7-squeezelite-git-2017-12-20...
/nix/store/7rlbfycapn8y4ydd3a2rj751mg0ixpk7-squeezelite-git-2017-12-20
```
