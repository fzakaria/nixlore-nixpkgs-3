From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: 4.0.2 -> 4.0.3
Date: Mon, 12 Nov 2018 22:50:11 +0000
Message-ID: <50289.c438056682@nixpkgs.nixlore.dev>
In-Reply-To: <50289@nixpkgs.nixlore.dev>
References: <50289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50289#issuecomment-438056682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50289&attempt_id=fe705042-9336-424e-b934-bd282082821d)

Attempted: libcec

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3
shrinking /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3/lib/libcec.so.4.0.3
shrinking /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3/bin/cecc-client-4.0.3
shrinking /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3/bin/cec-client-4.0.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3/lib  /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3/bin
patching script interpreter paths in /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3
checking for references to /build in /nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3...
/nix/store/l2w8isnh545bff4ga28cz4zdaqh8izsh-libcec-4.0.3
```
