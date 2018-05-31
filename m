From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdoc: init at 1.3.3
Date: Thu, 31 May 2018 15:48:28 +0000
Message-ID: <41315.c393577059@nixpkgs.nixlore.dev>
In-Reply-To: <41315@nixpkgs.nixlore.dev>
References: <41315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41315#issuecomment-393577059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41315&attempt_id=2f160d05-d13e-467c-9971-00db98bee3ce)

Attempted: scdoc

Partial log (click to expand)
```
install -Dm644 scdoc.1 /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3/share/man/man1/scdoc.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3
shrinking /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3/bin/scdoc
gzipping man pages under /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3/bin
patching script interpreter paths in /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3
checking for references to /build in /nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3...
/nix/store/x288yn41ji4mh8fkrhczzppbmnjnyfys-scdoc-1.3.3
```
