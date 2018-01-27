From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.32 -> 0.33
Date: Sat, 27 Jan 2018 09:31:50 +0000
Message-ID: <34320.r92021658@nixpkgs.nixlore.dev>
In-Reply-To: <34320@nixpkgs.nixlore.dev>
References: <34320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34320#pullrequestreview-92021658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33/lib  /nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33/bin 
patching script interpreter paths in /nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33
/nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-spectre-meltdown-checker-0.33.drv-0 in /nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33...
/nix/store/wvbw2j7yyg90pcbs5ni96w5rp0fvzvb3-spectre-meltdown-checker-0.33
```
