From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: 1.23.0 -> 1.24.0
Date: Thu, 16 Aug 2018 21:04:54 +0000
Message-ID: <45153.c413684502@nixpkgs.nixlore.dev>
In-Reply-To: <45153@nixpkgs.nixlore.dev>
References: <45153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45153#issuecomment-413684502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45153&attempt_id=b978ef23-0de2-4006-b15f-7513842c0f32)

Attempted: rtv

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0
gzipping man pages under /nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0/lib  /nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0/bin
patching script interpreter paths in /nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0
checking for references to /build in /nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0...
wrapping `/nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0/bin/rtv'...
/nix/store/ryrk9drzkrp4v68ps5s06cc4lndw1lln-rtv-1.24.0
```
