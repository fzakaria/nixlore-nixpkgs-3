From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.7 -> 6.4.8
Date: Thu, 17 May 2018 19:51:27 +0000
Message-ID: <40696.c389988232@nixpkgs.nixlore.dev>
In-Reply-To: <40696@nixpkgs.nixlore.dev>
References: <40696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40696#issuecomment-389988232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40696&attempt_id=7d0b6958-3d15-4159-83b9-eddb577db140)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/lib/libJAWS.so.6.4.8
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/lib  /nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/bin
patching script interpreter paths in /nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8
/nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8...
/nix/store/2bjwljxg8xr8f44h622mqc3xacy9419y-ace-6.4.8
```
