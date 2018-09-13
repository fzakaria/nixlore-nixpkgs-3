From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaview: init at 4.7
Date: Thu, 13 Sep 2018 10:08:43 +0000
Message-ID: <46595.c420955049@nixpkgs.nixlore.dev>
In-Reply-To: <46595@nixpkgs.nixlore.dev>
References: <46595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46595#issuecomment-420955049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46595&attempt_id=81660c32-5ed1-4d92-965e-d39996178307)

Attempted: seaview

Partial log (click to expand)
```
g++ -o seaview   seaview.o custom.o use_mase_files.o regions.o load_seq.o align.o xfmatpt.o comlines.o resource.o nexus.o viewasprots.o racnuc_fetch.o concatenate.o statistics.o trees.o treedraw.o addbootstrap.o least_squares_brl.o pseudoterminal.o unrooted.o pdf_or_ps.o svg.o threads.o tbe.o Fl_Native_File_Chooser_FLTK.o raa_acnuc.o parser.o md5.o zsockr.o misc_acnuc.o dnapars.o protpars.o seq.o phylip.o lwl.o bionj.o phyml_util.o  `fltk-config --use-images --ldflags` -ldl -lpthread -lz
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q4xjdzrrjn0lbqa144adfmn4agp4rwfw-seaview-4.7
shrinking /nix/store/q4xjdzrrjn0lbqa144adfmn4agp4rwfw-seaview-4.7/bin/seaview
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4xjdzrrjn0lbqa144adfmn4agp4rwfw-seaview-4.7/bin
patching script interpreter paths in /nix/store/q4xjdzrrjn0lbqa144adfmn4agp4rwfw-seaview-4.7
checking for references to /build in /nix/store/q4xjdzrrjn0lbqa144adfmn4agp4rwfw-seaview-4.7...
/nix/store/q4xjdzrrjn0lbqa144adfmn4agp4rwfw-seaview-4.7
```
