From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnotifystat: 0.02.00 -> 0.02.01
Date: Tue, 19 Jun 2018 21:03:46 +0000
Message-ID: <42271.c398545111@nixpkgs.nixlore.dev>
In-Reply-To: <42271@nixpkgs.nixlore.dev>
References: <42271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42271#issuecomment-398545111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42271&attempt_id=271a9d02-0153-4d48-86e6-aaf3c43876a3)

Attempted: fnotifystat

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01
shrinking /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01/sbin/fnotifystat
gzipping man pages under /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01/sbin
patching script interpreter paths in /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01
checking for references to /build in /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01...
moving /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01/sbin/* to /nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01/bin
/nix/store/0wss8yg3srjybmgk5wajdmkh3ci30i3z-fnotifystat-0.02.01
```
