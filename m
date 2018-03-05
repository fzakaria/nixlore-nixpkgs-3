From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: init at 1.8.2
Date: Mon, 05 Mar 2018 13:38:50 +0000
Message-ID: <36337.c370421408@nixpkgs.nixlore.dev>
In-Reply-To: <36337@nixpkgs.nixlore.dev>
References: <36337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36337#issuecomment-370421408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36337&attempt_id=1a923141-5401-42a5-befe-b22c3eed6c2d)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/dyf3w97m357israkdl7v5fb27izhqyqp-powerline-go-1.8.2-bin/bin 
patching script interpreter paths in /nix/store/dyf3w97m357israkdl7v5fb27izhqyqp-powerline-go-1.8.2-bin
checking for references to /tmp/nix-build-powerline-go-1.8.2.drv-0 in /nix/store/dyf3w97m357israkdl7v5fb27izhqyqp-powerline-go-1.8.2-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/hail9ih3bprv7bv2nk9vbi2nky10pj7a-powerline-go-1.8.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hail9ih3bprv7bv2nk9vbi2nky10pj7a-powerline-go-1.8.2
/nix/store/hail9ih3bprv7bv2nk9vbi2nky10pj7a-powerline-go-1.8.2/share/go/src/github.com/justjanne/powerline-go/generatePreview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-powerline-go-1.8.2.drv-0 in /nix/store/hail9ih3bprv7bv2nk9vbi2nky10pj7a-powerline-go-1.8.2...
/nix/store/dyf3w97m357israkdl7v5fb27izhqyqp-powerline-go-1.8.2-bin
```
