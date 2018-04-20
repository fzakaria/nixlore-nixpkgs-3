From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: 2.0.28 -> 2.0.29
Date: Fri, 20 Apr 2018 18:28:05 +0000
Message-ID: <39270.c383183079@nixpkgs.nixlore.dev>
In-Reply-To: <39270@nixpkgs.nixlore.dev>
References: <39270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39270#issuecomment-383183079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39270&attempt_id=d55cae8d-9d59-4f13-80de-24080d63dd8c)

Attempted: acpid

Partial log (click to expand)
```
shrinking /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/sbin/kacpimon
shrinking /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/sbin/acpid
shrinking /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/bin/acpi_listen
gzipping man pages under /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/bin  /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/sbin
patching script interpreter paths in /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29
checking for references to /build in /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29...
moving /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/sbin/* to /nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29/bin
/nix/store/vm7myzc830jgh1q5xmjc726xgw8fh933-acpid-2.0.29
```
