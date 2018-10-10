From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 2016-05-27 -> 2018-08-14
Date: Wed, 10 Oct 2018 09:58:17 +0000
Message-ID: <38033.c428512457@nixpkgs.nixlore.dev>
In-Reply-To: <38033@nixpkgs.nixlore.dev>
References: <38033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38033#issuecomment-428512457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38033&attempt_id=bb4d8c8e-7861-465c-a5b3-c1916d3b6cc7)

Attempted: squeezelite

Partial log (click to expand)
```
gcc main.o slimproto.o buffer.o stream.o utils.o output.o output_alsa.o output_pa.o output_stdout.o output_pack.o decode.o flac.o pcm.o mad.o vorbis.o mpg.o faad.o  -lasound -lpthread -lm -lrt -ldl -o squeezelite
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2yvnwrjpq6g99zhgzr1rgr1phw7vliyn-squeezelite-git-2018-08-14
shrinking /nix/store/2yvnwrjpq6g99zhgzr1rgr1phw7vliyn-squeezelite-git-2018-08-14/bin/squeezelite
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yvnwrjpq6g99zhgzr1rgr1phw7vliyn-squeezelite-git-2018-08-14/bin
patching script interpreter paths in /nix/store/2yvnwrjpq6g99zhgzr1rgr1phw7vliyn-squeezelite-git-2018-08-14
checking for references to /build in /nix/store/2yvnwrjpq6g99zhgzr1rgr1phw7vliyn-squeezelite-git-2018-08-14...
/nix/store/2yvnwrjpq6g99zhgzr1rgr1phw7vliyn-squeezelite-git-2018-08-14
```
