From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: backport updates and proper sandbox shell configuration
Date: Tue, 13 Mar 2018 18:17:43 +0000
Message-ID: <36919.c372767083@nixpkgs.nixlore.dev>
In-Reply-To: <36919@nixpkgs.nixlore.dev>
References: <36919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36919#issuecomment-372767083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36919&attempt_id=4458063f-31e8-467c-b2e8-f6bfb6cbacde)

Attempted: busybox, busybox-sandbox-shell

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1
shrinking /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1/bin/busybox
stripping (with flags -S) in /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1/bin  /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1/sbin 
patching script interpreter paths in /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1
checking for references to /tmp/nix-build-busybox-1.28.1.drv-0 in /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1...
moving /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1/sbin/* to /nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1/bin
/nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1
/nix/store/n1s82m1xrbygz99mv42fcz1yib3c2ggv-busybox-1.28.1
```
