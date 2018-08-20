From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.20.20 -> 0.20.21
Date: Mon, 20 Aug 2018 12:37:20 +0000
Message-ID: <45377.c414301969@nixpkgs.nixlore.dev>
In-Reply-To: <45377@nixpkgs.nixlore.dev>
References: <45377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45377#issuecomment-414301969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45377&attempt_id=6aefa3fb-316d-469d-b504-97d48a5034fc)

Attempted: mpd

Partial log (click to expand)
```
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/install -c -m 644 doc/mpd.conf.5 '/nix/store/9acyvwbfa4hj6rww25z34khhasrzyp6j-mpd-0.20.21/share/man/man5'
make[2]: Leaving directory '/private/tmp/nix-build-mpd-0.20.21.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-mpd-0.20.21.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/9acyvwbfa4hj6rww25z34khhasrzyp6j-mpd-0.20.21/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9acyvwbfa4hj6rww25z34khhasrzyp6j-mpd-0.20.21/bin
patching script interpreter paths in /nix/store/9acyvwbfa4hj6rww25z34khhasrzyp6j-mpd-0.20.21
/nix/store/9acyvwbfa4hj6rww25z34khhasrzyp6j-mpd-0.20.21
```
