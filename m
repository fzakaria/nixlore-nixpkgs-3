From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2c-tools: 3.1.2 -> 4.0
Date: Fri, 30 Mar 2018 00:59:28 +0000
Message-ID: <38093.c377415831@nixpkgs.nixlore.dev>
In-Reply-To: <38093@nixpkgs.nixlore.dev>
References: <38093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38093#issuecomment-377415831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38093&attempt_id=0e540f34-6e19-4142-a67b-9b5fe275a851)

Attempted: i2c-tools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/lib  /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/bin  /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/sbin
patching script interpreter paths in /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0
/nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/bin/decode-vaio: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
/nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/bin/decode-dimms: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
/nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/bin/decode-edid: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
/nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/bin/ddcmon: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
/nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/sbin/i2c-stub-from-dump: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0...
moving /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/sbin/* to /nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0/bin
/nix/store/01psgfkqwlff69addbhp08xi5z2p3y7w-i2c-tools-4.0
```
