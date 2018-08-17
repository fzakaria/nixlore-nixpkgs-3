From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.0 -> 6.5.1
Date: Fri, 17 Aug 2018 13:39:50 +0000
Message-ID: <45258.c413869281@nixpkgs.nixlore.dev>
In-Reply-To: <45258@nixpkgs.nixlore.dev>
References: <45258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45258#issuecomment-413869281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45258&attempt_id=e3b04dd6-ee24-44d0-9776-466620a3a6b5)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/bin/ace_gperf
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/lib  /nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/bin
patching script interpreter paths in /nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1
/nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1...
/nix/store/nc7ah5ikb3bdkpl6s3xwwjpwyg93y9rf-ace-6.5.1
```
