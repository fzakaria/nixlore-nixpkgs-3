From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.07.10 -> 2018.08.04
Date: Thu, 09 Aug 2018 15:04:43 +0000
Message-ID: <44817.c411790102@nixpkgs.nixlore.dev>
In-Reply-To: <44817@nixpkgs.nixlore.dev>
References: <44817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44817#issuecomment-411790102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44817&attempt_id=72ea69b9-f4d3-4796-815c-dbc9c1cc7b01)

Attempted: youtube-dl

Partial log (click to expand)
```
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04
gzipping man pages under /nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04/lib  /nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04/bin
patching script interpreter paths in /nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04
checking for references to /build in /nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04...
wrapping `/nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04/bin/youtube-dl'...
/nix/store/gawg84jw633jhvzb0fj0xjvsbwgnl9i0-python3.6-youtube-dl-2018.08.04
```
