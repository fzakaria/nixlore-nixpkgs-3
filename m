From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 02:28:00 +0000
Message-ID: <42150.c397927107@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-397927107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=538968ec-07f7-4b5e-a087-5a0789697cf1)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3z9laz8qnga7hf752fqnaqg8dgmj925-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/y3z9laz8qnga7hf752fqnaqg8dgmj925-libgcrypt-1.8.3-dev
/nix/store/y3z9laz8qnga7hf752fqnaqg8dgmj925-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/y3z9laz8qnga7hf752fqnaqg8dgmj925-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ph2g8qii8r29ilalqp86h2i0xbfmkdyg-libgcrypt-1.8.3-info
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ph2g8qii8r29ilalqp86h2i0xbfmkdyg-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/ph2g8qii8r29ilalqp86h2i0xbfmkdyg-libgcrypt-1.8.3-info...
/nix/store/6byxal6rvz235wz5rs9lam4kh1bd3wy1-libgcrypt-1.8.3
```
