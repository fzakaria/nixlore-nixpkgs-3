From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-dl: 2018.08.28 -> 2018.09.01, fix youtube download
Date: Fri, 07 Sep 2018 19:21:09 +0000
Message-ID: <46332.c419539855@nixpkgs.nixlore.dev>
In-Reply-To: <46332@nixpkgs.nixlore.dev>
References: <46332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46332#issuecomment-419539855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46332&attempt_id=6a70c96a-9ea8-4614-ae87-8a5e044f4580)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.9.1
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01
gzipping man pages under /nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01/lib  /nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01/bin
patching script interpreter paths in /nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01
checking for references to /build in /nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01...
wrapping `/nix/store/ms59m4ii98r2blfc5j6qadqbwph5vwfj-python3.6-youtube-dl-2018.09.01/bin/youtube-dl'...
```
