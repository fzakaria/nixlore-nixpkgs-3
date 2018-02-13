From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 13 Feb 2018 15:34:15 +0000
Message-ID: <34477.c365302791@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-365302791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=13399994-bcbc-461c-9d2f-9863380ab9c1)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0
shrinking /nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0/bin/htop
gzipping man pages under /nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0/bin 
patching script interpreter paths in /nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0
checking for references to /tmp/nix-build-htop-2.1.0.drv-0 in /nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0...
/nix/store/5a5f5d604p99iala1yrcgn1nw6al6rs9-ncurses-6.1
/nix/store/pvs1a45xcb6pkl1s3zsmd7g978f45fyy-htop-2.1.0
```
