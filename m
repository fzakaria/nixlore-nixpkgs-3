From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 2.6.2 -> 2.8.1
Date: Fri, 09 Nov 2018 21:00:25 +0000
Message-ID: <50065.c437493657@nixpkgs.nixlore.dev>
In-Reply-To: <50065@nixpkgs.nixlore.dev>
References: <50065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50065#issuecomment-437493657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50065&attempt_id=14b93029-4583-43c0-817b-f0e002a06bd5)

Attempted: libqalculate

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1hws713vqg041hg0ql9341p7gzdrl10g-libqalculate-2.8.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1hws713vqg041hg0ql9341p7gzdrl10g-libqalculate-2.8.1-dev/lib
patching script interpreter paths in /nix/store/1hws713vqg041hg0ql9341p7gzdrl10g-libqalculate-2.8.1-dev
checking for references to /build in /nix/store/1hws713vqg041hg0ql9341p7gzdrl10g-libqalculate-2.8.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/j7ihza40vwcjymi01kdx8frljxdfi9jz-libqalculate-2.8.1-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j7ihza40vwcjymi01kdx8frljxdfi9jz-libqalculate-2.8.1-doc
checking for references to /build in /nix/store/j7ihza40vwcjymi01kdx8frljxdfi9jz-libqalculate-2.8.1-doc...
/nix/store/b247b6p1mwbcp7xvg282bhz9hzlhb2cf-libqalculate-2.8.1
```
