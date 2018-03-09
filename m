From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshon: 20140712 -> 20160111.2
Date: Fri, 09 Mar 2018 04:46:08 +0000
Message-ID: <36602.c371712234@nixpkgs.nixlore.dev>
In-Reply-To: <36602@nixpkgs.nixlore.dev>
References: <36602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36602#issuecomment-371712234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36602&attempt_id=0d8eb227-84ae-4ab0-b327-b296e20eb97b)

Partial log (click to expand)
```
install -D jshon.1 /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2/share/man/man1//jshon.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2
shrinking /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2/bin/jshon
gzipping man pages under /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2/bin 
patching script interpreter paths in /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2
checking for references to /tmp/nix-build-jshon-20160111.2.drv-0 in /nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2...
/nix/store/pdxydl7lg0pbpcmh2332yygbb7b4vbq2-jshon-20160111.2
```
