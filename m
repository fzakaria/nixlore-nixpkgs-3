From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: fix build (tests)
Date: Wed, 21 Mar 2018 10:18:35 +0000
Message-ID: <37546.c374889788@nixpkgs.nixlore.dev>
In-Reply-To: <37546@nixpkgs.nixlore.dev>
References: <37546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37546#issuecomment-374889788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37546&attempt_id=60710c52-4436-4f1f-ac2f-6f89282dbfde)

Attempted: libhttpseverywhere

Partial log (click to expand)
```
shrinking /nix/store/2dlc3iix39080sqd43zyz43lc0cyz600-libhttpseverywhere-0.8.0/lib/libhttpseverywhere-0.8.so.0.8.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2dlc3iix39080sqd43zyz43lc0cyz600-libhttpseverywhere-0.8.0/lib
patching script interpreter paths in /nix/store/2dlc3iix39080sqd43zyz43lc0cyz600-libhttpseverywhere-0.8.0
checking for references to /build in /nix/store/2dlc3iix39080sqd43zyz43lc0cyz600-libhttpseverywhere-0.8.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/hbwbxf3mxbrw2mb980p1xsw0kqlc49dk-libhttpseverywhere-0.8.0-devdoc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hbwbxf3mxbrw2mb980p1xsw0kqlc49dk-libhttpseverywhere-0.8.0-devdoc
checking for references to /build in /nix/store/hbwbxf3mxbrw2mb980p1xsw0kqlc49dk-libhttpseverywhere-0.8.0-devdoc...
/nix/store/2dlc3iix39080sqd43zyz43lc0cyz600-libhttpseverywhere-0.8.0
```
