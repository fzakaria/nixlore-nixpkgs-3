From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.6 -> 4.2.7
Date: Sun, 14 Oct 2018 01:02:58 +0000
Message-ID: <48353.c429587724@nixpkgs.nixlore.dev>
In-Reply-To: <48353@nixpkgs.nixlore.dev>
References: <48353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48353#issuecomment-429587724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48353&attempt_id=ef0c6ec2-b360-4870-a4e2-a215aec02378)

Attempted: tvheadend

Partial log (click to expand)
```
find /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7/share/tvheadend -name .git -exec rm -rf {} \; &>/dev/null || /bin/true
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7
shrinking /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7/bin/.tvheadend-wrapped
gzipping man pages under /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7/bin
patching script interpreter paths in /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7
checking for references to /build in /nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7...
/nix/store/mhnxqhz2j5gsa8lnmw84fd7p71clkdi5-tvheadend-4.2.7
```
