From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: 2.14.0 -> 2.15.0
Date: Fri, 23 Nov 2018 07:15:25 +0000
Message-ID: <50941.c441168610@nixpkgs.nixlore.dev>
In-Reply-To: <50941@nixpkgs.nixlore.dev>
References: <50941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50941#issuecomment-441168610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50941&attempt_id=8d52f8a2-3208-4004-bcdb-26b7d192068c)

Attempted: timidity

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0/man to /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0
shrinking /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0/bin/timidity
gzipping man pages under /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0/bin
patching script interpreter paths in /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0
checking for references to /build in /nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0...
/nix/store/m480qw7cq0b51j3cdnf95pfdr9id1q6j-timidity-2.15.0
```
