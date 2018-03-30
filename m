From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2c-tools: 3.1.2 -> 4.0
Date: Fri, 30 Mar 2018 00:59:47 +0000
Message-ID: <38093.c377415877@nixpkgs.nixlore.dev>
In-Reply-To: <38093@nixpkgs.nixlore.dev>
References: <38093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38093#issuecomment-377415877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38093&attempt_id=2216a6a1-504f-42d7-8e0c-64e3df411883)

Attempted: i2c-tools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/lib  /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/bin  /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/sbin
patching script interpreter paths in /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0
/nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/sbin/i2c-stub-from-dump: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
/nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/bin/decode-edid: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
/nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/bin/ddcmon: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
/nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/bin/decode-vaio: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
/nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/bin/decode-dimms: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0...
moving /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/sbin/* to /nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0/bin
/nix/store/qbc77bhcmxxa66ksx88pflz43z5hmid8-i2c-tools-4.0
```
