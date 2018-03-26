From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: extend platforms to include all linux
Date: Mon, 26 Mar 2018 21:38:09 +0000
Message-ID: <37894.c376320444@nixpkgs.nixlore.dev>
In-Reply-To: <37894@nixpkgs.nixlore.dev>
References: <37894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37894#issuecomment-376320444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37894&attempt_id=1d0f6617-8819-4fce-8ba3-3eec0409001e)

Attempted: grub2

Partial log (click to expand)
```
shrinking /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3/sbin/pdata_tools
gzipping man pages under /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3/sbin
patching script interpreter paths in /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3
checking for references to /build in /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3...
moving /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3/sbin/* to /nix/store/vvi1xmkvwrqdb2kb37f5frrddclv5cb7-thin-provisioning-tools-0.6.3/bin
cannot build derivation '/nix/store/vhw815lccdj83igkvb13m383idkaw30f-lvm2-2.02.177.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d6chzxpvry4yhbd14dfvvhiz9svyns0p-grub-2.02.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d6chzxpvry4yhbd14dfvvhiz9svyns0p-grub-2.02.drv' failed
```
