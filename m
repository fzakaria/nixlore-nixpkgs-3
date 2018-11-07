From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-parser: 2017-12-18 -> 0.6.5
Date: Wed, 07 Nov 2018 10:10:22 +0000
Message-ID: <49865.c436572898@nixpkgs.nixlore.dev>
In-Reply-To: <49865@nixpkgs.nixlore.dev>
References: <49865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49865#issuecomment-436572898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49865&attempt_id=6e7a3824-02ba-4dee-b840-6d1a11788a50)

Attempted: python2.pkgs.lark-parser, python3.pkgs.lark-parser

Partial log (click to expand)
```
Successfully installed lark-parser-0.6.4
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1s0nrd1sz18x0ayipzj07nlfibrv4h0v-python3.6-lark-parser-0.6.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1s0nrd1sz18x0ayipzj07nlfibrv4h0v-python3.6-lark-parser-0.6.5/lib
patching script interpreter paths in /nix/store/1s0nrd1sz18x0ayipzj07nlfibrv4h0v-python3.6-lark-parser-0.6.5
checking for references to /build in /nix/store/1s0nrd1sz18x0ayipzj07nlfibrv4h0v-python3.6-lark-parser-0.6.5...
/nix/store/cc0lhqh47wd5m9pwndqqrv77hm9yd33p-python2.7-lark-parser-0.6.5
/nix/store/1s0nrd1sz18x0ayipzj07nlfibrv4h0v-python3.6-lark-parser-0.6.5
```
