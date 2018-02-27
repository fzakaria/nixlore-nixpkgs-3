From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mksh: 56b -> 56c
Date: Tue, 27 Feb 2018 15:22:57 +0000
Message-ID: <35859.c368914326@nixpkgs.nixlore.dev>
In-Reply-To: <35859@nixpkgs.nixlore.dev>
References: <35859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35859#issuecomment-368914326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35859&attempt_id=1799bfdc-cd3a-42e3-a6a5-6546346479b0)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c
shrinking /nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c/bin/mksh
gzipping man pages under /nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c/bin 
patching script interpreter paths in /nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c
checking for references to /tmp/nix-build-mksh-56c.drv-0 in /nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c...
/nix/store/88xmgl9p82fph7d8qqzp48iqvkh688jd-mksh-56c
```
