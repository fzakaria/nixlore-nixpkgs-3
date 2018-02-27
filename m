From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdas: 0.4.4 -> 0.4.5
Date: Tue, 27 Feb 2018 16:35:54 +0000
Message-ID: <35876.c368940557@nixpkgs.nixlore.dev>
In-Reply-To: <35876@nixpkgs.nixlore.dev>
References: <35876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35876#issuecomment-368940557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35876&attempt_id=671fd698-8360-47cf-9294-24fb18ae749d)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5/man to /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5
shrinking /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5/bin/mpdas
gzipping man pages under /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5/bin
patching script interpreter paths in /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5
checking for references to /build in /nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5...
/nix/store/xwr7jwixmj2ib28rr1c4xmkpwk7hbb82-mpdas-0.4.5
```
