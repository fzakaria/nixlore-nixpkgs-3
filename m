From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: 3.12.2 -> 3.12.3
Date: Thu, 22 Feb 2018 07:48:30 +0000
Message-ID: <35315.c367594715@nixpkgs.nixlore.dev>
In-Reply-To: <35315@nixpkgs.nixlore.dev>
References: <35315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35315#issuecomment-367594715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35315&attempt_id=5c343482-459a-4408-8a47-b4fd97530b8d)

Partial log (click to expand)
```
Successfully installed awsebcli-3.12.3
/tmp/nix-build-awsebcli-3.12.3.drv-0/awsebcli-3.12.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3/lib  /nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3/bin 
patching script interpreter paths in /nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3
checking for references to /tmp/nix-build-awsebcli-3.12.3.drv-0 in /nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3...
wrapping `/nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3/bin/ebp'...
wrapping `/nix/store/dm9s2kgxb52kyqp1y8g31b6d9sjnpsdw-awsebcli-3.12.3/bin/eb'...
```
