From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws_shell: use python3 and buildPythonApplication
Date: Fri, 03 Aug 2018 18:01:38 +0000
Message-ID: <44418.c410331429@nixpkgs.nixlore.dev>
In-Reply-To: <44418@nixpkgs.nixlore.dev>
References: <44418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44418#issuecomment-410331429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44418&attempt_id=7e0b9b51-d5fa-492b-ba5a-35ea0016ebbf)

Attempted: aws_shell, awscli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0/lib  /nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0/bin
patching script interpreter paths in /nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0
checking for references to /build in /nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0...
wrapping `/nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0/bin/aws-shell-mkindex'...
wrapping `/nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0/bin/aws-shell'...
/nix/store/0a454bzfnpfl9zaaqv3j8c2a3w40xgsa-aws-shell-0.2.0
/nix/store/vvd13h8r0pczgyiygfa0pdfjrp0f53br-python3.6-awscli-1.15.66
```
