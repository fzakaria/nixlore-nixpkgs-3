From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.14.47 -> 1.14.50
Date: Wed, 21 Mar 2018 20:39:13 +0000
Message-ID: <37496.c375087746@nixpkgs.nixlore.dev>
In-Reply-To: <37496@nixpkgs.nixlore.dev>
References: <37496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37496#issuecomment-375087746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37496&attempt_id=b350f972-6948-4c68-bf94-a37b3cf98b1d)

Attempted: awscli

Partial log (click to expand)
```
Successfully installed awscli-1.14.50
/tmp/nix-build-awscli-1.14.50.drv-0/awscli-1.14.50
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50/lib  /nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50/bin 
patching script interpreter paths in /nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50
checking for references to /tmp/nix-build-awscli-1.14.50.drv-0 in /nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50...
wrapping `/nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50/bin/aws'...
wrapping `/nix/store/2hm2nkciscqnbb4mjkp4lmi1ivgwqg7c-awscli-1.14.50/bin/aws_completer'...
```
