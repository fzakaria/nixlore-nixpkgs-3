From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fping: 3.16 -> 4.0
Date: Thu, 08 Mar 2018 15:04:39 +0000
Message-ID: <36521.c371513686@nixpkgs.nixlore.dev>
In-Reply-To: <36521@nixpkgs.nixlore.dev>
References: <36521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36521#issuecomment-371513686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36521&attempt_id=841e3986-260e-4a0e-a76d-e244309439cd)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0
shrinking /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0/sbin/fping
gzipping man pages under /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0/sbin 
patching script interpreter paths in /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0
checking for references to /tmp/nix-build-fping-4.0.drv-0 in /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0...
moving /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0/sbin/* to /nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0/bin
/nix/store/mcwq9l7zxi30ksdmlfj5vlcw98dv08ny-fping-4.0
```
