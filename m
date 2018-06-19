From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja-extensions: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 23:45:01 +0000
Message-ID: <42284.c398579741@nixpkgs.nixlore.dev>
In-Reply-To: <42284@nixpkgs.nixlore.dev>
References: <42284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42284#issuecomment-398579741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42284&attempt_id=d0f39113-5f8f-4468-9261-2afa4c58da59)

Attempted: mate.caja-extensions

Partial log (click to expand)
```
shrinking /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/lib/caja/extensions-2.0/libcaja-gksu.so
shrinking /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/lib/caja/extensions-2.0/libcaja-image-converter.so
shrinking /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/lib/caja/extensions-2.0/libcaja-sendto.so
shrinking /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/lib/caja/extensions-2.0/libcaja-open-terminal.so
gzipping man pages under /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/lib  /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1/bin
patching script interpreter paths in /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1
checking for references to /build in /nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1...
/nix/store/yx9h8xkpk0n1jnmb3axnlhx7818g30l6-caja-extensions-1.20.1
```
