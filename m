From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.1 -> 2.3.2
Date: Tue, 08 May 2018 17:41:12 +0000
Message-ID: <40181.c387483718@nixpkgs.nixlore.dev>
In-Reply-To: <40181@nixpkgs.nixlore.dev>
References: <40181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40181#issuecomment-387483718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40181&attempt_id=df77ba16-3e93-4363-a90e-9ccbb95e02f3)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2/bin/keepassxc-cli
shrinking /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2/bin/keepassxc-proxy
shrinking /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2/bin/keepassxc
gzipping man pages under /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2/lib  /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2/bin
patching script interpreter paths in /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2
checking for references to /build in /nix/store/8aw124yspldrpxyaw6nsslg4abxmkzn0-keepassxc-2.3.2...
postPatchMkspecs
postPatchMkspecs
```
