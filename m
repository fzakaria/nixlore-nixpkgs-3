From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 00:41:40 +0000
Message-ID: <42150.c397917753@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-397917753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=9a4b71bf-7251-48f9-9125-6278c2b07164)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ny7csbzsr62xn42gyyli2zyn6sb4nlyi-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/ny7csbzsr62xn42gyyli2zyn6sb4nlyi-libgcrypt-1.8.3-dev
/nix/store/ny7csbzsr62xn42gyyli2zyn6sb4nlyi-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ny7csbzsr62xn42gyyli2zyn6sb4nlyi-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/nn1jab3xsjigipmr074w99qgn5jngilr-libgcrypt-1.8.3-info
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nn1jab3xsjigipmr074w99qgn5jngilr-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/nn1jab3xsjigipmr074w99qgn5jngilr-libgcrypt-1.8.3-info...
/nix/store/10xx873751vf0vkb1l0wbs884xqgh03h-libgcrypt-1.8.3
```
