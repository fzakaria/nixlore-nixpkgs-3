From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ht: fix gcc7 compilation
Date: Sat, 10 Mar 2018 15:57:56 +0000
Message-ID: <36753.c372040387@nixpkgs.nixlore.dev>
In-Reply-To: <36753@nixpkgs.nixlore.dev>
References: <36753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36753#issuecomment-372040387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36753&attempt_id=63253aa3-ebb5-48ee-aa68-5ff654035627)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-ht-2.1.0.drv-0/ht-2.1.0'
make[1]: Leaving directory '/tmp/nix-build-ht-2.1.0.drv-0/ht-2.1.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5cbd1dbzc6r8hxgfzlaqsvdi6r4p7yqm-ht-2.1.0
shrinking /nix/store/5cbd1dbzc6r8hxgfzlaqsvdi6r4p7yqm-ht-2.1.0/bin/ht
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cbd1dbzc6r8hxgfzlaqsvdi6r4p7yqm-ht-2.1.0/bin 
patching script interpreter paths in /nix/store/5cbd1dbzc6r8hxgfzlaqsvdi6r4p7yqm-ht-2.1.0
checking for references to /tmp/nix-build-ht-2.1.0.drv-0 in /nix/store/5cbd1dbzc6r8hxgfzlaqsvdi6r4p7yqm-ht-2.1.0...
/nix/store/5cbd1dbzc6r8hxgfzlaqsvdi6r4p7yqm-ht-2.1.0
```
