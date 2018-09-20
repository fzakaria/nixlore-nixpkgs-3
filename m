From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.0 -> 0.2.1
Date: Thu, 20 Sep 2018 19:21:15 +0000
Message-ID: <47037.c423302014@nixpkgs.nixlore.dev>
In-Reply-To: <47037@nixpkgs.nixlore.dev>
References: <47037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47037#issuecomment-423302014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47037&attempt_id=b9ce4303-e1a5-4dd6-943a-a974df06624f)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1
shrinking /nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1/lib/python3.6/site-packages/_openshot.so
shrinking /nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1/lib/libopenshot.so.0.2.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1/lib
patching script interpreter paths in /nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1
checking for references to /build in /nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1...
postPatchMkspecs
/nix/store/vsas3q4gfv83mk8a3aa4lbqkw8dx0jjr-libopenshot-0.2.1
```
