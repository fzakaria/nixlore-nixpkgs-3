From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:26:47 +0000
Message-ID: <36682.c371920459@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-371920459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36682&attempt_id=4e8ffe66-ff1c-495e-a197-cc18413d4969)

Partial log (click to expand)
```
 man /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/share/man/man1/sbcl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5
shrinking /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/bin/sbcl
gzipping man pages under /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/lib  /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/bin 
patching script interpreter paths in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5
checking for references to /tmp/nix-build-sbcl-1.4.5.drv-0 in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5...
/nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5
```
