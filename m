From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sun, 09 Sep 2018 21:24:29 +0000
Message-ID: <44076.c419746032@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#issuecomment-419746032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44076&attempt_id=96bb263a-dec4-4917-a8a0-4588f93964df)

Attempted: lumo

Partial log (click to expand)
```
Finished bundling. Nexe binary can be found in build/lumo
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wfiml0x4cyj3yipy1mckhm1fkxxr8v0q-lumo-1.9.0-alpha
shrinking /nix/store/wfiml0x4cyj3yipy1mckhm1fkxxr8v0q-lumo-1.9.0-alpha/bin/lumo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wfiml0x4cyj3yipy1mckhm1fkxxr8v0q-lumo-1.9.0-alpha/bin
patching script interpreter paths in /nix/store/wfiml0x4cyj3yipy1mckhm1fkxxr8v0q-lumo-1.9.0-alpha
checking for references to /build in /nix/store/wfiml0x4cyj3yipy1mckhm1fkxxr8v0q-lumo-1.9.0-alpha...
/nix/store/wfiml0x4cyj3yipy1mckhm1fkxxr8v0q-lumo-1.9.0-alpha
```
