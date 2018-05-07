From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: 1.0.17 -> 1.0.18
Date: Mon, 07 May 2018 11:09:48 +0000
Message-ID: <40107.c387032863@nixpkgs.nixlore.dev>
In-Reply-To: <40107@nixpkgs.nixlore.dev>
References: <40107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40107#issuecomment-387032863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40107&attempt_id=97811786-4a17-45fa-ad1f-9c72f751669b)

Attempted: gsm

Partial log (click to expand)
```
chmod 444 /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18/man/man3/gsm_print.3
make[1]: Leaving directory '/private/tmp/nix-build-gsm-1.0.18.drv-0/gsm-1.0-pl18'
install: Done.
post-installation fixup
moving /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18/man to /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18/share/man
gzipping man pages under /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18/lib  /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18/bin
patching script interpreter paths in /nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18
/nix/store/k646a30pxml0mhly0a5lj3p47np63g8b-gsm-1.0.18
```
