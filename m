From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android sdk, libibert, libbfd: Clean ups
Date: Sat, 24 Feb 2018 03:32:14 +0000
Message-ID: <35441.c368195877@nixpkgs.nixlore.dev>
In-Reply-To: <35441@nixpkgs.nixlore.dev>
References: <35441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35441#issuecomment-368195877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35441&attempt_id=76d4518c-2d0e-4876-a856-099779167621)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jcy4xhpwsv4a08sxa0s70sn4lfz6lnm-openjdk-8u172b02-jre/lib  /nix/store/1jcy4xhpwsv4a08sxa0s70sn4lfz6lnm-openjdk-8u172b02-jre/bin 
patching script interpreter paths in /nix/store/1jcy4xhpwsv4a08sxa0s70sn4lfz6lnm-openjdk-8u172b02-jre
checking for references to /tmp/nix-build-openjdk-8u172b02.drv-0 in /nix/store/1jcy4xhpwsv4a08sxa0s70sn4lfz6lnm-openjdk-8u172b02-jre...
not an ELF executable
not an ELF executable
not an ELF executable
/nix/store/37608ics5q1f5r8kj0h1m92c4gwyryls-libbfd-2.28.1
/nix/store/h50wjij22d791im48sqhmzbpf8zmf9fc-libiberty-7.3.0
/nix/store/z809g4r05wha5cidcny9r96z6vl5c1ji-openjdk-8u172b02
```
