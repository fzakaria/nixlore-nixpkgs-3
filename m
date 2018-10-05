From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.09.26 -> 2018.10.05
Date: Fri, 05 Oct 2018 22:30:22 +0000
Message-ID: <47940.c427515739@nixpkgs.nixlore.dev>
In-Reply-To: <47940@nixpkgs.nixlore.dev>
References: <47940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47940#issuecomment-427515739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47940&attempt_id=358c14c6-77cb-436e-9648-1fc85d118eee)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.10.5
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05
gzipping man pages under /nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05/lib  /nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05/bin
patching script interpreter paths in /nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05
checking for references to /build in /nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05...
wrapping `/nix/store/7kyg0fhw4w8mq6jwqvzarlckgvmnplmr-python3.6-youtube-dl-2018.10.05/bin/youtube-dl'...
```
