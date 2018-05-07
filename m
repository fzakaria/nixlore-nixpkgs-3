From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.2 -> 5.2.3
Date: Mon, 07 May 2018 10:56:19 +0000
Message-ID: <40105.c387030137@nixpkgs.nixlore.dev>
In-Reply-To: <40105@nixpkgs.nixlore.dev>
References: <40105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40105#issuecomment-387030137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40105&attempt_id=2bca91db-3a58-4f6c-bce2-0acb4af1ea72)

Attempted: gnuplot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3
shrinking /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3/libexec/gnuplot/5.2/gnuplot_x11
shrinking /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3/bin/.gnuplot-wrapped
gzipping man pages under /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3/libexec  /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3/bin
patching script interpreter paths in /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3
checking for references to /build in /nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3...
/nix/store/4k91m2knwnwgbkzdqcsgsz1mwaxzddyg-gnuplot-5.2.3
```
