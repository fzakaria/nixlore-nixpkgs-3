From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.07.10 -> 2018.08.04
Date: Thu, 09 Aug 2018 15:04:47 +0000
Message-ID: <44817.c411790119@nixpkgs.nixlore.dev>
In-Reply-To: <44817@nixpkgs.nixlore.dev>
References: <44817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44817#issuecomment-411790119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44817&attempt_id=65bc9fae-551a-44bf-bca4-7816e4de58d7)

Attempted: python2.pkgs.youtube-dl, python3.pkgs.youtube-dl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04
gzipping man pages under /nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04/lib  /nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04/bin
patching script interpreter paths in /nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04
checking for references to /build in /nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04...
wrapping `/nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04/bin/youtube-dl'...
/nix/store/z0xaa0vrvblp7cqv220r7sl392sy877g-python2.7-youtube-dl-2018.08.04
/nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04
```
