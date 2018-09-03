From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.42 -> 1.43
Date: Mon, 03 Sep 2018 20:23:20 +0000
Message-ID: <46009.c418188109@nixpkgs.nixlore.dev>
In-Reply-To: <46009@nixpkgs.nixlore.dev>
References: <46009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46009#issuecomment-418188109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46009&attempt_id=44ea3001-bbdb-48d2-95ee-9daad8615efc)

Attempted: rclone

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6ncavhdp3db5yrcjg5i5wgcbkl3mhjz3-rclone-1.43-bin/bin
patching script interpreter paths in /nix/store/6ncavhdp3db5yrcjg5i5wgcbkl3mhjz3-rclone-1.43-bin
checking for references to /build in /nix/store/6ncavhdp3db5yrcjg5i5wgcbkl3mhjz3-rclone-1.43-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/22lflj25r8h4jdqww0k8nplkn6xf8pkq-rclone-1.43-man
gzipping man pages under /nix/store/22lflj25r8h4jdqww0k8nplkn6xf8pkq-rclone-1.43-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/22lflj25r8h4jdqww0k8nplkn6xf8pkq-rclone-1.43-man
checking for references to /build in /nix/store/22lflj25r8h4jdqww0k8nplkn6xf8pkq-rclone-1.43-man...
/nix/store/6ncavhdp3db5yrcjg5i5wgcbkl3mhjz3-rclone-1.43-bin
```
