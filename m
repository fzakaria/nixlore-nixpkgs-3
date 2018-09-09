From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.43 -> 1.43.1
Date: Sun, 09 Sep 2018 22:37:45 +0000
Message-ID: <46448.c419750139@nixpkgs.nixlore.dev>
In-Reply-To: <46448@nixpkgs.nixlore.dev>
References: <46448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46448#issuecomment-419750139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46448&attempt_id=87b09681-336e-4bf9-8d22-e1baab16fbc3)

Attempted: rclone

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4n8469yyjhaw23r6nhihd9qhvn15kfnx-rclone-1.43.1-bin/bin
patching script interpreter paths in /nix/store/4n8469yyjhaw23r6nhihd9qhvn15kfnx-rclone-1.43.1-bin
checking for references to /build in /nix/store/4n8469yyjhaw23r6nhihd9qhvn15kfnx-rclone-1.43.1-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/82hnyxf59kx77lp0w18yar9hklsl5p5f-rclone-1.43.1-man
gzipping man pages under /nix/store/82hnyxf59kx77lp0w18yar9hklsl5p5f-rclone-1.43.1-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/82hnyxf59kx77lp0w18yar9hklsl5p5f-rclone-1.43.1-man
checking for references to /build in /nix/store/82hnyxf59kx77lp0w18yar9hklsl5p5f-rclone-1.43.1-man...
/nix/store/4n8469yyjhaw23r6nhihd9qhvn15kfnx-rclone-1.43.1-bin
```
