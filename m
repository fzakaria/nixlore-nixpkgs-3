From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.43 -> 1.43.1
Date: Sun, 09 Sep 2018 22:33:35 +0000
Message-ID: <46448.c419749914@nixpkgs.nixlore.dev>
In-Reply-To: <46448@nixpkgs.nixlore.dev>
References: <46448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46448#issuecomment-419749914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46448&attempt_id=dca3b38a-3d34-4fe6-9eb7-6a19d353c87d)

Attempted: rclone

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qs9xkv2i5i6rrxd7j7qdxlfjcwmwyphl-rclone-1.43.1-bin/bin
patching script interpreter paths in /nix/store/qs9xkv2i5i6rrxd7j7qdxlfjcwmwyphl-rclone-1.43.1-bin
checking for references to /build in /nix/store/qs9xkv2i5i6rrxd7j7qdxlfjcwmwyphl-rclone-1.43.1-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/wnr72irxqqdh36i6klbcp0ni4kvpmi4j-rclone-1.43.1-man
gzipping man pages under /nix/store/wnr72irxqqdh36i6klbcp0ni4kvpmi4j-rclone-1.43.1-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wnr72irxqqdh36i6klbcp0ni4kvpmi4j-rclone-1.43.1-man
checking for references to /build in /nix/store/wnr72irxqqdh36i6klbcp0ni4kvpmi4j-rclone-1.43.1-man...
/nix/store/qs9xkv2i5i6rrxd7j7qdxlfjcwmwyphl-rclone-1.43.1-bin
```
