From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: move to DRVs over PPDs
Date: Thu, 15 Mar 2018 01:31:10 +0000
Message-ID: <37048.c373230304@nixpkgs.nixlore.dev>
In-Reply-To: <37048@nixpkgs.nixlore.dev>
References: <37048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37048#issuecomment-373230304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37048&attempt_id=b74d94ac-a841-42e4-8248-f4c309f7885a)

Attempted: splix

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315
shrinking /nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315/lib/cups/filter/pstoqpdl
shrinking /nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315/lib/cups/filter/rastertoqpdl
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315/lib
patching script interpreter paths in /nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315
checking for references to /build in /nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315...
/nix/store/3lcgmfrjmxqnglw33wggs7pcsv3bhrjx-splix-svn-315
```
