From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.20 -> 6.2
Date: Thu, 08 Nov 2018 15:51:48 +0000
Message-ID: <49911.c437045268@nixpkgs.nixlore.dev>
In-Reply-To: <49911@nixpkgs.nixlore.dev>
References: <49911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49911#issuecomment-437045268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49911&attempt_id=bbbaa3c2-1639-4907-8787-34215daf9530)

Attempted: wcslib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2
shrinking /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2/bin/fitshdr
shrinking /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2/lib/libwcs.so.6.2
gzipping man pages under /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2/lib  /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2/bin
patching script interpreter paths in /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2
checking for references to /build in /nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2...
/nix/store/dkajiwk2l68g9dbzxc5x7w1x7xih1xvv-wcslib-6.2
```
