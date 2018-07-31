From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Tue, 31 Jul 2018 12:32:50 +0000
Message-ID: <44239.c409204205@nixpkgs.nixlore.dev>
In-Reply-To: <44239@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#issuecomment-409204205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44239&attempt_id=407d8cfb-c9d0-4f8d-b252-1b13efebd0ab)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4/lib  /nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4/bin
patching script interpreter paths in /nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4
/nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/grlcs2s6hzmra5r6sdb2l612q3002ssn-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4...
wrapping `/nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4/bin/pre-commit-validate-manifest'...
wrapping `/nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4/bin/pre-commit-validate-config'...
wrapping `/nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4/bin/pre-commit'...
/nix/store/ccnm03kwjb59231p0gws3vvz8799q4sn-pre_commit-1.10.4
```
