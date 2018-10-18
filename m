From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Thu, 18 Oct 2018 12:12:42 +0000
Message-ID: <47987.c430984976@nixpkgs.nixlore.dev>
In-Reply-To: <47987@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#issuecomment-430984976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47987&attempt_id=ac3a08bb-e2a4-4c26-ae3a-94b474805341)

Attempted: scribusUnstable

Partial log (click to expand)
```
shrinking /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/lib/scribus/plugins/libxpsexplugin.so
shrinking /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/lib/scribus/plugins/libsvgexplugin.so
shrinking /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/lib/scribus/plugins/libscribusexportpixmap.so
shrinking /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/bin/scribus
gzipping man pages under /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/lib  /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13/bin
patching script interpreter paths in /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13
checking for references to /build in /nix/store/2sc68x2xv6s7zwq2j5krysi1xrm50vib-scribus-unstable-2018-10-13...
postPatchMkspecs
```
