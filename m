From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.7 -> 1.5.8
Date: Tue, 29 May 2018 19:32:41 +0000
Message-ID: <41221.c392913639@nixpkgs.nixlore.dev>
In-Reply-To: <41221@nixpkgs.nixlore.dev>
References: <41221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41221#issuecomment-392913639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41221&attempt_id=483c253f-e2df-46df-bda0-c3ba640a5f79)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8
shrinking /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
shrinking /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8/bin/yoshimi
gzipping man pages under /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8/lib  /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8/bin
patching script interpreter paths in /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8
checking for references to /build in /nix/store/v15a8y13x8wjphs4c74p5hfiar7i4pxy-yoshimi-1.5.8...
```
