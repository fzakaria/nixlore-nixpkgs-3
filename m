From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor security backports for 18.03
Date: Thu, 04 Oct 2018 17:24:58 +0000
Message-ID: <47873.c427102273@nixpkgs.nixlore.dev>
In-Reply-To: <47873@nixpkgs.nixlore.dev>
References: <47873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47873#issuecomment-427102273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47873&attempt_id=380828d9-7773-4d77-962b-ee200b03cc5d)

Attempted: gollum, jekyll

Partial log (click to expand)
```
Successfully installed jemoji-0.10.1
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5lvgxdd8bh1yzx9vv57hmbkn7vzm6hsc-ruby2.4.4-jemoji-0.10.1
patching script interpreter paths in /nix/store/5lvgxdd8bh1yzx9vv57hmbkn7vzm6hsc-ruby2.4.4-jemoji-0.10.1
checking for references to /build in /nix/store/5lvgxdd8bh1yzx9vv57hmbkn7vzm6hsc-ruby2.4.4-jemoji-0.10.1...
building '/nix/store/xmmnw79fns5v349m048pvgwamaykqs2h-jekyll-3.7.4.drv'...
created 134 symlinks in user environment
/nix/store/2fl1wliwhy723asm6n84634v95wdgxcm-gollum-4.1.4
/nix/store/1mhl44lkanydr6dms9fhnx1i02aa91cn-jekyll-3.7.4
```
