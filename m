From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: init at 3.3.3
Date: Mon, 12 Nov 2018 17:35:38 +0000
Message-ID: <47511.c437966818@nixpkgs.nixlore.dev>
In-Reply-To: <47511@nixpkgs.nixlore.dev>
References: <47511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47511#issuecomment-437966818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47511&attempt_id=e1c8335b-6842-4ec6-b17c-2428607c6390)

Attempted: gremlin-console

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9p9gcb1v2qlakxcmx4j1s9m5zf8yyk8-gremlin-console-3.3.4/bin
patching script interpreter paths in /nix/store/j9p9gcb1v2qlakxcmx4j1s9m5zf8yyk8-gremlin-console-3.3.4
/nix/store/j9p9gcb1v2qlakxcmx4j1s9m5zf8yyk8-gremlin-console-3.3.4/opt/bin/gremlin-console: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/j9p9gcb1v2qlakxcmx4j1s9m5zf8yyk8-gremlin-console-3.3.4
```
