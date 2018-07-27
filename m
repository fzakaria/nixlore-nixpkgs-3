From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: 2018-01-0 -> 2018-07-23
Date: Fri, 27 Jul 2018 13:34:11 +0000
Message-ID: <44150.c408419834@nixpkgs.nixlore.dev>
In-Reply-To: <44150@nixpkgs.nixlore.dev>
References: <44150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44150#issuecomment-408419834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44150&attempt_id=5a023f6b-b79e-469b-b150-0165bd31d0d9)

Attempted: universal-ctags

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23
shrinking /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23/bin/ctags
shrinking /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23/bin/readtags
gzipping man pages under /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23/bin
patching script interpreter paths in /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23
checking for references to /build in /nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23...
/nix/store/1j2qh1d07jw94gih1sijlg9phl84r2k3-universal-ctags-2018-07-23
```
