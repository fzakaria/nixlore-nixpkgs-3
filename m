From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxpaint: init at 0.9.22
Date: Mon, 30 Apr 2018 20:03:27 +0000
Message-ID: <39432.c385512202@nixpkgs.nixlore.dev>
In-Reply-To: <39432@nixpkgs.nixlore.dev>
References: <39432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39432#issuecomment-385512202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39432&attempt_id=db7a30e6-dca3-4827-929b-29b9ca26d28b)

Attempted: tuxpaint

Partial log (click to expand)
```
shrinking /nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/bin/tuxpaint
gzipping man pages under /nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/lib  /nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/bin
patching script interpreter paths in /nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22
/nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/share/tuxpaint/fonts/locale/zh_tw_docs/do_it.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/bin/tuxpaint-import: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22/bin/tp-magic-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22...
/nix/store/hjng1v0qfc9skfdcldbmnfjkicbrb6m7-tuxpaint-0.9.22
```
