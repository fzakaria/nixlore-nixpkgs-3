From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] innoextract: support extraction of multi-file archives
Date: Mon, 09 Apr 2018 07:28:53 +0000
Message-ID: <33999.c379660317@nixpkgs.nixlore.dev>
In-Reply-To: <33999@nixpkgs.nixlore.dev>
References: <33999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33999#issuecomment-379660317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33999&attempt_id=3154ece1-04b3-44db-9106-f3453f96e847)

Attempted: innoextract, unar

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1
shrinking /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1/bin/lsar
shrinking /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1/bin/unar
gzipping man pages under /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1/bin
patching script interpreter paths in /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1
checking for references to /tmp/nix-build-unar-1.10.1.drv-0 in /nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1...
/nix/store/4rfx0gj2p1nsmqqm9kh1pp2xs2cnmk13-innoextract-1.6
/nix/store/zmwqsp9dj510gjl681m0nz435yv1mygc-unar-1.10.1
```
