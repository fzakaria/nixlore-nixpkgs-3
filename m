From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.0.1 -> 6.1.0
Date: Thu, 15 Mar 2018 08:44:13 +0000
Message-ID: <37080.c373301781@nixpkgs.nixlore.dev>
In-Reply-To: <37080@nixpkgs.nixlore.dev>
References: <37080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37080#issuecomment-373301781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37080&attempt_id=e327569c-aeaf-4ab7-a819-e2ddb1a1cfe7)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhjwnv6qib92lg654nyi8dl71nbii41r-pmd-6.1.0/lib  /nix/store/zhjwnv6qib92lg654nyi8dl71nbii41r-pmd-6.1.0/bin
patching script interpreter paths in /nix/store/zhjwnv6qib92lg654nyi8dl71nbii41r-pmd-6.1.0
/nix/store/zhjwnv6qib92lg654nyi8dl71nbii41r-pmd-6.1.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/zhjwnv6qib92lg654nyi8dl71nbii41r-pmd-6.1.0
```
