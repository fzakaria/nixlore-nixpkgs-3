From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imwheel: init at 1.0.0pre12
Date: Fri, 23 Nov 2018 23:20:07 +0000
Message-ID: <50868.c441328850@nixpkgs.nixlore.dev>
In-Reply-To: <50868@nixpkgs.nixlore.dev>
References: <50868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50868#issuecomment-441328850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50868&attempt_id=97521874-74b4-4355-8f61-8eaeec4b04fe)

Attempted: imwheel

Partial log (click to expand)
```
make[1]: Leaving directory '/build/imwheel-1.0.0pre12'
post-installation fixup
moving /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12/man to /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12
shrinking /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12/bin/imwheel
gzipping man pages under /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12/bin
patching script interpreter paths in /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12
checking for references to /build in /nix/store/ck235im4w9jgs9hfahjg6g4skrx4pbjf-imwheel-1.0.0pre12...
```
