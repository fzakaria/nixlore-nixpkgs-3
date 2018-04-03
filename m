From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Tue, 03 Apr 2018 10:10:22 +0000
Message-ID: <38255.c378199220@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#issuecomment-378199220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38255&attempt_id=f939b3c2-09d3-46d5-a53c-b53355154bbc)

Attempted: python2.pkgs.readlike, python3.pkgs.readlike, python2.pkgs.ReParser, python3.pkgs.ReParser, hangups

Partial log (click to expand)
```
writing top-level names to hangups.egg-info/top_level.txt
reading manifest file 'hangups.egg-info/SOURCES.txt'
writing manifest file 'hangups.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.001s

OK
[31;1merror:[0m build of '/nix/store/1mn9qw0zlrillcmbg9djyrniwkx9nan7-python2.7-ReParser-1.4.3.drv' failed
```
