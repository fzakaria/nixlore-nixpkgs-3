From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap_ng: 0.7.8 -> 0.7.9
Date: Tue, 20 Mar 2018 17:59:32 +0000
Message-ID: <37470.c374697424@nixpkgs.nixlore.dev>
In-Reply-To: <37470@nixpkgs.nixlore.dev>
References: <37470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37470#issuecomment-374697424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37470&attempt_id=8718fd48-bfc5-4fe6-b35c-c4505023c0ec)

Attempted: libcap_ng

Partial log (click to expand)
```
shrinking /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/bin/filecap
shrinking /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/bin/pscap
shrinking /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/bin/netcap
shrinking /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/lib/libcap-ng.so.0.0.0
gzipping man pages under /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/share/man/
/nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/lib  /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9/bin
patching script interpreter paths in /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9
checking for references to /tmp/nix-build-libcap-ng-0.7.9.drv-0 in /nix/store/s6hxbgihfzp3phh3904idpw3jpn1k371-libcap-ng-0.7.9...
```
