From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.2 -> 5.2.4
Date: Wed, 07 Nov 2018 03:20:14 +0000
Message-ID: <49850.c436491074@nixpkgs.nixlore.dev>
In-Reply-To: <49850@nixpkgs.nixlore.dev>
References: <49850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49850#issuecomment-436491074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49850&attempt_id=0730700c-7a0b-4582-9232-016304954845)

Attempted: dbeaver

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4
shrinking /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4/dbeaver/plugins/org.eclipse.equinox.security.linux.x86_64_1.1.100.v20180827-1235/libkeystorelinuxnative.so
shrinking /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.800.v20180827-1352/eclipse_1705.so
shrinking /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4/dbeaver/dbeaver
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4/bin
patching script interpreter paths in /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4
checking for references to /build in /nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4...
/nix/store/mlzhmayk2jgwm2mgxfghynp1bk6r105v-dbeaver-ce-5.2.4
```
