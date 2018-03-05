From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: init at 1.8.2
Date: Mon, 05 Mar 2018 13:42:10 +0000
Message-ID: <36337.c370422307@nixpkgs.nixlore.dev>
In-Reply-To: <36337@nixpkgs.nixlore.dev>
References: <36337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36337#issuecomment-370422307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36337&attempt_id=5f84b938-5cab-4d23-9e3a-edc65d389aaf)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fyivwn3vnkf65dgxq9v6p5k42r74algp-powerline-go-1.8.2-bin/bin
patching script interpreter paths in /nix/store/fyivwn3vnkf65dgxq9v6p5k42r74algp-powerline-go-1.8.2-bin
checking for references to /build in /nix/store/fyivwn3vnkf65dgxq9v6p5k42r74algp-powerline-go-1.8.2-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/lfrkasyd1xadll23m6jqxac1ay5rsch7-powerline-go-1.8.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lfrkasyd1xadll23m6jqxac1ay5rsch7-powerline-go-1.8.2
/nix/store/lfrkasyd1xadll23m6jqxac1ay5rsch7-powerline-go-1.8.2/share/go/src/github.com/justjanne/powerline-go/generatePreview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/lfrkasyd1xadll23m6jqxac1ay5rsch7-powerline-go-1.8.2...
/nix/store/fyivwn3vnkf65dgxq9v6p5k42r74algp-powerline-go-1.8.2-bin
```
