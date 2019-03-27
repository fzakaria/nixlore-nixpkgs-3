From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc missing: How to use releaseTools.debBuild?
Date: Wed, 27 Mar 2019 07:48:49 +0000
Message-ID: <58379.c477020620@nixpkgs.nixlore.dev>
In-Reply-To: <58379@nixpkgs.nixlore.dev>
References: <58379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58379#issuecomment-477020620
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's embarrasing.

But now I get this output (only the last few lines):

```
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
running tests
no Makefile or custom buildPhase, doing nothing
installing

checkinstall 1.6.2, Copyright 2009 Felipe Eduardo Sanchez Diaz Duran
           This software is released under the GNU GPL.

The checkinstallrc file was not found at:
/nix/store/wa35g83h4xpv0nadq688hgn2r90ay06l-checkinstall-1.6.2/sbin/../checkinstallrc

Assuming default values.


*****************************************
**** Debian package creation selected ***
*****************************************

This package will be built according to these values:

0 -  Maintainer: [ root@(none) ]
1 -  Summary: [ Package created with checkinstall 1.6.2 ]
2 -  Name:    [ openssl-1.0.2r ]
3 -  Version: [ 0.0.0 ]
4 -  Release: [ 1 ]
5 -  License: [ GPL ]
6 -  Group:   [ checkinstall ]
7 -  Architecture: [ amd64 ]
8 -  Source location: [ openssl-1.0.2r-bin ]
9 -  Alternate source location: [  ]
10 - Requires: [  ]
11 - Provides: [ openssl-1.0.2r ]
12 - Conflicts: [  ]
13 - Replaces: [  ]

Enter a number to change any of them or press ENTER to continue:

Installing with /bin/sh -c make install...

========================= Installation results ===========================
make: *** No rule to make target 'install'.  Stop.

****  Installation failed. Aborting package creation.

Cleaning up...OK

Bye.

[   28.254749] reboot: Power down
```
