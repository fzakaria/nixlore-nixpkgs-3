From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.0.6 -> 1.0.7
Date: Thu, 17 May 2018 10:11:00 +0000
Message-ID: <40649.c389816764@nixpkgs.nixlore.dev>
In-Reply-To: <40649@nixpkgs.nixlore.dev>
References: <40649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40649#issuecomment-389816764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40649&attempt_id=3d4baf65-988e-4ee3-b20d-46f96d183787)

Attempted: pam_u2f

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7
shrinking /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7/bin/pamu2fcfg
shrinking /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7/lib/security/pam_u2f.so
gzipping man pages under /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7/lib  /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7/bin
patching script interpreter paths in /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7
checking for references to /build in /nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7...
/nix/store/a0chwxrcl8dw6r82g3m4m9z6mks40z5c-pam_u2f-1.0.7
```
