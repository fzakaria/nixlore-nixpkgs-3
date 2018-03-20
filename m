From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.enlightenment: 0.22.1 -> 0.22.2
Date: Tue, 20 Mar 2018 08:48:00 +0000
Message-ID: <37421.c374518672@nixpkgs.nixlore.dev>
In-Reply-To: <37421@nixpkgs.nixlore.dev>
References: <37421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37421#issuecomment-374518672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37421&attempt_id=0c1fa653-42fc-4495-8a74-fc3fceb29cd2)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/lib/enlightenment/modules/syscon/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/lib/enlightenment/modules/conf/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/lib/enlightenment/modules/xkbswitch/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/lib/enlightenment/modules/vkbd/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/lib/enlightenment/modules/conf_performance/linux-gnu-x86_64-0.22/module.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/lib  /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/bin
patching script interpreter paths in /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2
/nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-enlightenment-0.22.2.drv-0 in /nix/store/4ixnxk46b8vidn8iz7vdm4xsvxzz6700-enlightenment-0.22.2...
```
