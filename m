From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 2.2.2 -> 2.2.3
Date: Sun, 08 Apr 2018 03:20:02 +0000
Message-ID: <38590.c379516596@nixpkgs.nixlore.dev>
In-Reply-To: <38590@nixpkgs.nixlore.dev>
References: <38590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38590#issuecomment-379516596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38590&attempt_id=0a3710b2-b4fd-4e83-b886-11a68e6f27ab)

Attempted: cheat

Partial log (click to expand)
```
Requirement already satisfied: pygments>=1.6.0 in /nix/store/a71125ww7yi8ai8slmhr1cqpiqskwnfz-python3.6-Pygments-2.2.0/lib/python3.6/site-packages (from cheat==2.2.3)
Installing collected packages: cheat
Successfully installed cheat-2.2.3
/private/tmp/nix-build-cheat-2.2.3.drv-0/source
post-installation fixup
gzipping man pages under /nix/store/q7isw2vfiiqki0fdc9jmj1k306ixi1yq-cheat-2.2.3/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q7isw2vfiiqki0fdc9jmj1k306ixi1yq-cheat-2.2.3/lib  /nix/store/q7isw2vfiiqki0fdc9jmj1k306ixi1yq-cheat-2.2.3/bin
patching script interpreter paths in /nix/store/q7isw2vfiiqki0fdc9jmj1k306ixi1yq-cheat-2.2.3
wrapping `/nix/store/q7isw2vfiiqki0fdc9jmj1k306ixi1yq-cheat-2.2.3/bin/cheat'...
```
