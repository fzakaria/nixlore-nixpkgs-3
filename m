From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.44 -> 1.45
Date: Thu, 29 Nov 2018 01:28:42 +0000
Message-ID: <51186.c442670936@nixpkgs.nixlore.dev>
In-Reply-To: <51186@nixpkgs.nixlore.dev>
References: <51186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51186#issuecomment-442670936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51186&attempt_id=7b97fbfd-ecbb-478b-82ad-eeeb93bd489e)

Attempted: rclone

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/62x3l5a68rppnlj0lf1l0cjjv080nwdy-rclone-1.45-bin/bin
patching script interpreter paths in /nix/store/62x3l5a68rppnlj0lf1l0cjjv080nwdy-rclone-1.45-bin
checking for references to /build in /nix/store/62x3l5a68rppnlj0lf1l0cjjv080nwdy-rclone-1.45-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/dyalv8nqbg68gxkr0szxl7ifbhlrj3qj-rclone-1.45-man
gzipping man pages under /nix/store/dyalv8nqbg68gxkr0szxl7ifbhlrj3qj-rclone-1.45-man/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dyalv8nqbg68gxkr0szxl7ifbhlrj3qj-rclone-1.45-man
checking for references to /build in /nix/store/dyalv8nqbg68gxkr0szxl7ifbhlrj3qj-rclone-1.45-man...
/nix/store/62x3l5a68rppnlj0lf1l0cjjv080nwdy-rclone-1.45-bin
```
