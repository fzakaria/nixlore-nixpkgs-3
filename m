From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: override files should be in /etc/firejail
Date: Wed, 03 Oct 2018 08:41:12 +0000
Message-ID: <47718.c426556993@nixpkgs.nixlore.dev>
In-Reply-To: <47718@nixpkgs.nixlore.dev>
References: <47718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47718#issuecomment-426556993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47718&attempt_id=68058206-5ea8-47f8-970f-c42fd4e1c756)

Attempted: firejail

Partial log (click to expand)
```
shrinking /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/lib/firejail/fbuilder
shrinking /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/lib/firejail/fsec-print
shrinking /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/lib/firejail/fldd
shrinking /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/lib/firejail/libtracelog.so
gzipping man pages under /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/lib  /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56/bin
patching script interpreter paths in /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56
checking for references to /build in /nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56...
/nix/store/ihdd5cabj1scjmfdbiz2l24wix5kpy2s-firejail-0.9.56
```
