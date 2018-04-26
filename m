From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thefuck: 3.25 -> 3.26
Date: Thu, 26 Apr 2018 04:54:06 +0000
Message-ID: <39520.c384512696@nixpkgs.nixlore.dev>
In-Reply-To: <39520@nixpkgs.nixlore.dev>
References: <39520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39520#issuecomment-384512696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39520&attempt_id=1620c8d0-3f77-47af-8ee1-4300af127633)

Attempted: thefuck

Partial log (click to expand)
```
Requirement already satisfied: wcwidth in /nix/store/0rd9ibg6l9zbsxs3d1399285r9rz8k43-python3.6-wcwidth-0.1.6/lib/python3.6/site-packages (from pyte->thefuck==3.26)
Installing collected packages: thefuck
Successfully installed thefuck-3.26
/private/tmp/nix-build-thefuck-3.26.drv-0/source
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpr6spsd152xx4ncciz90jmr4akw3bsi-thefuck-3.26/lib  /nix/store/hpr6spsd152xx4ncciz90jmr4akw3bsi-thefuck-3.26/bin
patching script interpreter paths in /nix/store/hpr6spsd152xx4ncciz90jmr4akw3bsi-thefuck-3.26
wrapping `/nix/store/hpr6spsd152xx4ncciz90jmr4akw3bsi-thefuck-3.26/bin/thefuck'...
wrapping `/nix/store/hpr6spsd152xx4ncciz90jmr4akw3bsi-thefuck-3.26/bin/fuck'...
```
