From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: 1.6.19 -> 1.6.20
Date: Sat, 31 Mar 2018 18:04:58 +0000
Message-ID: <38239.c377711879@nixpkgs.nixlore.dev>
In-Reply-To: <38239@nixpkgs.nixlore.dev>
References: <38239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38239#issuecomment-377711879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38239&attempt_id=b9782f25-f78f-4c9d-9fae-0f7f746eaa53)

Attempted: freeswitch

Partial log (click to expand)
```
shrinking /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/lib/freeswitch/mod/mod_b64.so
shrinking /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/lib/freeswitch/mod/mod_amr.so
shrinking /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/lib/libfreeswitch.so.1.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/lib  /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/bin
patching script interpreter paths in /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20
/nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/bin/fsxs: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20/bin/gentls_cert: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20...
/nix/store/84xkk9w4fl9znawi0izfvyqa55yjm4g3-freeswitch-1.6.20
```
