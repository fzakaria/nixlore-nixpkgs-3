From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 01:26:47 +0000
Message-ID: <44650.c411253843@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411253843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=ec3daa70-bde9-4772-92c1-8cadefbc9fd8)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/bin/rasm2
shrinking /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/bin/r2agent
shrinking /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/bin/rahash2
gzipping man pages under /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/lib  /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/bin
patching script interpreter paths in /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0
/nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0...
/nix/store/ixy8knlak75s0fb79clwix5z8b2yln2b-radare2-2.8.0
```
