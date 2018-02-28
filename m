From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 28 Feb 2018 13:54:25 +0000
Message-ID: <35162.c369245781@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-369245781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=3e13b92f-9edc-408a-a42b-19cf50b06134)

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/kihf6hdn1xn24yvag46shgdl4mhf4hp4-python2.7-six-1.11.0/lib/python2.7/site-packages (from cmd2==0.8.0)
Requirement already satisfied: pyparsing>=2.0.1 in /nix/store/9cp853ylv5fsv0bjs5azdil5wawp2md7-python2.7-pyparsing-2.2.0/lib/python2.7/site-packages (from cmd2==0.8.0)
Installing collected packages: cmd2
Successfully installed cmd2-0.8.0
/private/tmp/nix-build-python2.7-cmd2-0.8.0.drv-0/source
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vy2xnzy1s37js652if4p0g75iyw1cajl-python2.7-cmd2-0.8.0/lib
patching script interpreter paths in /nix/store/vy2xnzy1s37js652if4p0g75iyw1cajl-python2.7-cmd2-0.8.0
/nix/store/vy2xnzy1s37js652if4p0g75iyw1cajl-python2.7-cmd2-0.8.0
```
