From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libf2c: 20100903 -> 20130927
Date: Fri, 09 Mar 2018 06:09:15 +0000
Message-ID: <36607.c371722835@nixpkgs.nixlore.dev>
In-Reply-To: <36607@nixpkgs.nixlore.dev>
References: <36607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36607#issuecomment-371722835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36607&attempt_id=dd637452-861b-4cd6-bbb0-4f847649569d)

Partial log (click to expand)
```
ar: creating libf2c.a
ranlib libf2c.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6vvrb5gv988h40kyb2w6ag8nbd77r0wa-libf2c-20130927
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vvrb5gv988h40kyb2w6ag8nbd77r0wa-libf2c-20130927/lib
patching script interpreter paths in /nix/store/6vvrb5gv988h40kyb2w6ag8nbd77r0wa-libf2c-20130927
checking for references to /build in /nix/store/6vvrb5gv988h40kyb2w6ag8nbd77r0wa-libf2c-20130927...
/nix/store/6vvrb5gv988h40kyb2w6ag8nbd77r0wa-libf2c-20130927
```
