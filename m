From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.08.04 -> 2018.09.10
Date: Sat, 15 Sep 2018 17:30:15 +0000
Message-ID: <46708.c421603969@nixpkgs.nixlore.dev>
In-Reply-To: <46708@nixpkgs.nixlore.dev>
References: <46708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46708#issuecomment-421603969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46708&attempt_id=03b15ee1-b5fb-48e9-b8ab-1c22d2d079fc)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.9.10
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10
gzipping man pages under /nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10/lib  /nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10/bin
patching script interpreter paths in /nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10
checking for references to /build in /nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10...
wrapping `/nix/store/f5as1z1xknnp50srr67ylp408whnpxa4-python3.6-youtube-dl-2018.09.10/bin/youtube-dl'...
```
