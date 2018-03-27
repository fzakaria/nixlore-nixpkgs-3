From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: mythtv: 0.27.4 -> 29.1
Date: Tue, 27 Mar 2018 22:32:35 +0000
Message-ID: <37940.c376697518@nixpkgs.nixlore.dev>
In-Reply-To: <37940@nixpkgs.nixlore.dev>
References: <37940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37940#issuecomment-376697518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37940&attempt_id=7c0a9d03-33c4-4d66-9b63-2442b6aff7e9)

Attempted: mythtv

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1/lib  /nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1/bin
patching script interpreter paths in /nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1
/nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1/share/mythtv/mythconverg_backup.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
/nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1/share/mythtv/internetcontent/twit.tv.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1/share/mythtv/internetcontent/topdocumentaryfilm.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1/share/mythtv/mythconverg_restore.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
checking for references to /tmp/nix-build-mythtv-29.1.drv-0 in /nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1...
postPatchMkspecs
/nix/store/7wnicidgr50vydlih4dcfrn33ncczbzh-mythtv-29.1
```
