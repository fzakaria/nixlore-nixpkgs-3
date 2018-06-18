From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 01:12:01 +0000
Message-ID: <42150.c397919937@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-397919937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=a52cdf7a-d8f9-43dc-b5b7-007404a5fa67)

Attempted: libgcrypt

Partial log (click to expand)
```
gzipping man pages under /nix/store/6mkay7dl42g0shawyps4980418vg5yc9-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mkay7dl42g0shawyps4980418vg5yc9-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/6mkay7dl42g0shawyps4980418vg5yc9-libgcrypt-1.8.3-dev
/nix/store/6mkay7dl42g0shawyps4980418vg5yc9-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6mkay7dl42g0shawyps4980418vg5yc9-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ivx78f6l4nfmwa2wkkyb3j3y7diyvi4c-libgcrypt-1.8.3-info
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ivx78f6l4nfmwa2wkkyb3j3y7diyvi4c-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/ivx78f6l4nfmwa2wkkyb3j3y7diyvi4c-libgcrypt-1.8.3-info...
```
