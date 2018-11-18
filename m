From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.internetarchive: 1.7.2 -> 1.8.1
Date: Sun, 18 Nov 2018 01:33:47 +0000
Message-ID: <50538.c439660534@nixpkgs.nixlore.dev>
In-Reply-To: <50538@nixpkgs.nixlore.dev>
References: <50538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50538#issuecomment-439660534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50538&attempt_id=5ea98934-d477-4797-a003-e4e6719f9190)

Attempted: python27Packages.internetarchive, python36Packages.internetarchive

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1/lib  /nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1/bin
patching script interpreter paths in /nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1
checking for references to /build in /nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1...
wrapping `/nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1/bin/ia'...
/nix/store/204jdydc8qqs0lgiyys1ibd5b5iab3ld-python2.7-internetarchive-1.8.1
/nix/store/fwrr2wm3zp1fbis2v1x3nj4pzfyvw2rp-python3.6-internetarchive-1.8.1
```
