From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.3 -> 1.2.5
Date: Fri, 17 Aug 2018 11:09:18 +0000
Message-ID: <45239.c413833115@nixpkgs.nixlore.dev>
In-Reply-To: <45239@nixpkgs.nixlore.dev>
References: <45239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45239#issuecomment-413833115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45239&attempt_id=be37cd61-1aee-412a-8728-4195cfab5727)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5
shrinking /nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5/bin/fwup
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5/bin
patching script interpreter paths in /nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5
/nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5...
/nix/store/cqgm678fzv6abwzvj3n3xcs331gc69jb-fwup-1.2.5
```
