From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: init at 0.1.2
Date: Mon, 09 Apr 2018 08:01:35 +0000
Message-ID: <38374.c379668088@nixpkgs.nixlore.dev>
In-Reply-To: <38374@nixpkgs.nixlore.dev>
References: <38374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38374#issuecomment-379668088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38374&attempt_id=8e982d70-73ea-4673-8fce-784a14339af7)

Attempted: nix-pin

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l4g7wm0riakfcghng5h7q4qmkbni103a-nix-pin-0.1.2
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4g7wm0riakfcghng5h7q4qmkbni103a-nix-pin-0.1.2/bin
patching script interpreter paths in /nix/store/l4g7wm0riakfcghng5h7q4qmkbni103a-nix-pin-0.1.2
/nix/store/l4g7wm0riakfcghng5h7q4qmkbni103a-nix-pin-0.1.2/bin/nix-pin: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/l4g7wm0riakfcghng5h7q4qmkbni103a-nix-pin-0.1.2...
/nix/store/l4g7wm0riakfcghng5h7q4qmkbni103a-nix-pin-0.1.2
```
