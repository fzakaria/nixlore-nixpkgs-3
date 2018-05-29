From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.45 -> 5.46
Date: Tue, 29 May 2018 23:44:04 +0000
Message-ID: <41232.c392983229@nixpkgs.nixlore.dev>
In-Reply-To: <41232@nixpkgs.nixlore.dev>
References: <41232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41232#issuecomment-392983229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41232&attempt_id=ba6e300b-ecba-43d8-a08c-b2f53a63fcb6)

Attempted: stunnel

Partial log (click to expand)
```
make[1]: Leaving directory '/build/stunnel-5.46'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46
shrinking /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46/bin/stunnel
shrinking /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46/lib/stunnel/libstunnel.so
gzipping man pages under /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46/lib  /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46/bin
patching script interpreter paths in /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46
checking for references to /build in /nix/store/9dvqa02pamz2wgzrpsjlzvf02qlmmabj-stunnel-5.46...
```
