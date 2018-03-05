From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: init at 0.16.1
Date: Mon, 05 Mar 2018 07:28:12 +0000
Message-ID: <36327.c370331848@nixpkgs.nixlore.dev>
In-Reply-To: <36327@nixpkgs.nixlore.dev>
References: <36327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36327#issuecomment-370331848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36327&attempt_id=2c1c70d0-4769-40cb-8808-f7457daa7e8e)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1
shrinking /nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1/bin/freedroidRPG
gzipping man pages under /nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1/bin 
patching script interpreter paths in /nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1
checking for references to /tmp/nix-build-freedroidrpg-0.16.1.drv-0 in /nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1...
/nix/store/rwplgy8dgfyw4b7dc0r7qlv45lya83gy-freedroidrpg-0.16.1
```
