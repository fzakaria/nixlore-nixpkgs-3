From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.52 -> 0.9.54
Date: Thu, 17 May 2018 14:47:38 +0000
Message-ID: <40676.c389893097@nixpkgs.nixlore.dev>
In-Reply-To: <40676@nixpkgs.nixlore.dev>
References: <40676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40676#issuecomment-389893097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40676&attempt_id=60198bec-f9f4-46f4-93c3-ab458183fcea)

Attempted: firejail

Partial log (click to expand)
```
shrinking /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/lib/firejail/fbuilder
shrinking /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/lib/firejail/fsec-print
shrinking /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/lib/firejail/fldd
shrinking /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/lib/firejail/libtracelog.so
gzipping man pages under /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/lib  /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54/bin
patching script interpreter paths in /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54
checking for references to /build in /nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54...
/nix/store/5zjr9idl48c08apan8gh45wh971i49i9-firejail-0.9.54
```
