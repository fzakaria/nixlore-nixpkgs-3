From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.6 -> 6.4.7
Date: Sat, 17 Mar 2018 16:15:27 +0000
Message-ID: <37255.c373932188@nixpkgs.nixlore.dev>
In-Reply-To: <37255@nixpkgs.nixlore.dev>
References: <37255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37255#issuecomment-373932188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37255&attempt_id=8a87073a-a6e2-4ebf-bb7f-e69b28c5a4ff)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/lib/libACE.so.6.4.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/lib  /nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/bin
patching script interpreter paths in /nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7
/nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7...
/nix/store/725m60i4sjsyfj5rsyj3qbpfv7wvh2vg-ace-6.4.7
```
