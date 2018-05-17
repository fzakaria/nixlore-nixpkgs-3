From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: add option to enable WebDAV
Date: Thu, 17 May 2018 23:31:55 +0000
Message-ID: <40623.c390045638@nixpkgs.nixlore.dev>
In-Reply-To: <40623@nixpkgs.nixlore.dev>
References: <40623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40623#issuecomment-390045638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40623&attempt_id=622f9316-e136-4540-bc75-dce69da8c984)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/lib/mod_deflate.so
shrinking /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/lib/mod_compress.so
shrinking /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/sbin/lighttpd-angel
shrinking /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/sbin/lighttpd
gzipping man pages under /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/lib  /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/sbin
patching script interpreter paths in /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49
checking for references to /build in /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49...
moving /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/sbin/* to /nix/store/13vgm7fgmqbmgzgac0vryv8fhkkz08x9-lighttpd-1.4.49/bin
```
