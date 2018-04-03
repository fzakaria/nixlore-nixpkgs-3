From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Tue, 03 Apr 2018 10:06:32 +0000
Message-ID: <38255.c378198180@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#issuecomment-378198180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38255&attempt_id=6ebba905-6607-4dcf-9907-b10574d08f4c)

Attempted: python2.pkgs.readlike, python3.pkgs.readlike, python2.pkgs.ReParser, python3.pkgs.ReParser, hangups

Partial log (click to expand)
```
writing top-level names to hangups.egg-info/top_level.txt
reading manifest file 'hangups.egg-info/SOURCES.txt'
writing manifest file 'hangups.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
[31;1merror:[0m build of '/nix/store/yn0512lk1gcw535za7v9qzj2gklga7zj-python2.7-ReParser-1.4.3.drv' failed
```
