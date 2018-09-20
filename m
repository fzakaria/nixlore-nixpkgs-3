From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:02:41 +0000
Message-ID: <47023.c423278376@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423278376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=a0cb4ce0-27e8-474e-bb9f-59e764d82f15)

Attempted: nethack

Partial log (click to expand)
```
                /usr/bin/true games perm record logfile xlogfile ; \
                chmod 0600 perm record logfile xlogfile )
true; sys/unix/hints/macosx.sh editsysconf sys/unix/sysconf /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/games/lib/nethackdir/sysconf; /usr/bin/true  /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/games/lib/nethackdir/sysconf; /usr/bin/true games /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/games/lib/nethackdir/sysconf; chmod 0600 /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/games/lib/nethackdir/sysconf;
You may also want to reinstall the man pages via the doc Makefile.
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/libexec  /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/bin
patching script interpreter paths in /nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1
/nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/abp821niw07wf3q1c6zggl1aw044k2jb-nethack-3.6.1
```
