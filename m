From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcsh: patch to fix w/musl
Date: Sat, 09 Jun 2018 08:28:37 +0000
Message-ID: <41740.c395951108@nixpkgs.nixlore.dev>
In-Reply-To: <41740@nixpkgs.nixlore.dev>
References: <41740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41740#issuecomment-395951108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41740&attempt_id=a1634f33-b116-42b4-a305-0e072e5d5b71)

Attempted: tcsh

Partial log (click to expand)
```
mv: cannot stat '/nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00/bin/tcsh': No such file or directory
make: [Makefile:601: install] Error 1 (ignored)
cp tcsh /nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00/bin/tcsh
chmod 755 /nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00/bin/tcsh
post-installation fixup
gzipping man pages under /nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00/bin
patching script interpreter paths in /nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00
/nix/store/9f2a914aa4sd5mvlrf9ki2f0kjzsx1gs-tcsh-6.20.00
```
