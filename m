From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 5.0.0 -> 6.0.0
Date: Fri, 30 Mar 2018 02:54:41 +0000
Message-ID: <38096.c377431603@nixpkgs.nixlore.dev>
In-Reply-To: <38096@nixpkgs.nixlore.dev>
References: <38096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38096#issuecomment-377431603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38096&attempt_id=628f792e-32cb-4a92-a46a-b80dc4dae562)

Attempted: gecode

Partial log (click to expand)
```
shrinking /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/lib/libgecodeint.so.46.0
shrinking /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/lib/libgecodesearch.so.46.0
shrinking /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/lib/libgecodekernel.so.46.0
shrinking /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/lib/libgecodesupport.so.46.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/lib  /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/bin
patching script interpreter paths in /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0
/nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0/bin/mzn-gecode: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0...
/nix/store/1ipcsiprf1v0j122fnklyphplslvk7qh-gecode-6.0.0
```
