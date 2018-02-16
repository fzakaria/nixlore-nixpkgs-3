From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: 1.10.7 -> 1.10.8
Date: Fri, 16 Feb 2018 04:38:05 +0000
Message-ID: <35007.c366142247@nixpkgs.nixlore.dev>
In-Reply-To: <35007@nixpkgs.nixlore.dev>
References: <35007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35007#issuecomment-366142247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35007&attempt_id=e7de8e51-6742-4ee4-9c64-2cfaecd224f6)

Partial log (click to expand)
```
shrinking /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/bin/conky
shrinking /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/lib/conky/libimlib2.so
shrinking /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/lib/conky/libcairo.so
shrinking /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/lib/conky/libcairo_imlib2_helper.so
gzipping man pages under /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/lib  /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8/bin 
patching script interpreter paths in /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8
checking for references to /tmp/nix-build-conky-1.10.8.drv-0 in /nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8...
/nix/store/9vf2y10dhiljg8cc74zpnxyifijim00j-conky-1.10.8
```
