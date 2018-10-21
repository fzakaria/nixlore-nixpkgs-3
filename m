From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Sun, 21 Oct 2018 14:18:50 +0000
Message-ID: <48140.c431672761@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#issuecomment-431672761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48140&attempt_id=788e449e-303e-43b8-9759-781298b4d9ce)

Attempted: guacamole

Partial log (click to expand)
```
shrinking /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/lib/libguac.so.12.3.0
shrinking /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/lib/libguac-client-vnc.so.0.0.0
shrinking /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/sbin/.guacd-wrapped
gzipping man pages under /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/lib  /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/sbin
patching script interpreter paths in /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14
checking for references to /build in /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14...
moving /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/sbin/* to /nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14/bin
/nix/store/gylilqgrz4xsx0sqaq6j6xx3jnxh8wr0-guacamole-0.9.14
```
