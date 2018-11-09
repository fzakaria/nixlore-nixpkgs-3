From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyx: 0.1.4 -> 0.1.5
Date: Fri, 09 Nov 2018 23:11:22 +0000
Message-ID: <50084.c437524409@nixpkgs.nixlore.dev>
In-Reply-To: <50084@nixpkgs.nixlore.dev>
References: <50084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50084#issuecomment-437524409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50084&attempt_id=a53d7aa6-c553-43d1-b8ce-6b82d5846a7e)

Attempted: hyx

Partial log (click to expand)
```
install: creating directory '/nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5/bin'
'hyx' -> '/nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5/bin/hyx'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5
shrinking /nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5/bin/hyx
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5/bin
patching script interpreter paths in /nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5
checking for references to /build in /nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5...
/nix/store/5bqgwryhxrd4w70qxrpv7kg5gn790fbv-hyx-0.1.5
```
