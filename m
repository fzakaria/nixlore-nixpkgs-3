From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.6.6 -> 1.7.0
Date: Thu, 15 Mar 2018 12:39:53 +0000
Message-ID: <37097.c373362069@nixpkgs.nixlore.dev>
In-Reply-To: <37097@nixpkgs.nixlore.dev>
References: <37097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37097#issuecomment-373362069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37097&attempt_id=c907017e-1498-4834-bd0a-1880333c8764)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/lib/rspamd/libtorch.so
shrinking /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/lib/rspamd/libpaths.so
shrinking /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/lib/rspamd/libTHNN.so
shrinking /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/lib/rspamd/librspamd-actrie.so
gzipping man pages under /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/lib  /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/bin
patching script interpreter paths in /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0
/nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/xl2awz14zbw0id5fhg7anbwm1j547krp-rspamd-1.7.0...
```
