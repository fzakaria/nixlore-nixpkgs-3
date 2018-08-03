From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws_shell: use python3 and buildPythonApplication
Date: Fri, 03 Aug 2018 18:02:10 +0000
Message-ID: <44418.c410331568@nixpkgs.nixlore.dev>
In-Reply-To: <44418@nixpkgs.nixlore.dev>
References: <44418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44418#issuecomment-410331568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44418&attempt_id=e839df5d-a083-4a56-af24-8d01abd6e48c)

Attempted: aws_shell, awscli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0/lib  /nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0/bin
patching script interpreter paths in /nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0
checking for references to /build in /nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0...
wrapping `/nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0/bin/aws-shell'...
wrapping `/nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0/bin/aws-shell-mkindex'...
/nix/store/n9r54np79hchymr9hc4vgsqsk8k962dr-aws-shell-0.2.0
/nix/store/58ka2z5cdz4dcsfw2pyf2x0amymrmdzl-python3.6-awscli-1.15.66
```
