From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsyncd: 2.1.6 -> 2.2.2
Date: Tue, 27 Feb 2018 06:29:08 +0000
Message-ID: <35828.c368761776@nixpkgs.nixlore.dev>
In-Reply-To: <35828@nixpkgs.nixlore.dev>
References: <35828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35828#issuecomment-368761776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35828&attempt_id=29e108fa-3dbc-4464-b9b1-150c22cb5cd8)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2/man to /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2
shrinking /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2/bin/lsyncd
gzipping man pages under /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2/bin 
patching script interpreter paths in /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2
checking for references to /tmp/nix-build-lsyncd-2.2.2.drv-0 in /nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2...
/nix/store/3f76mczmag2wnkww6la0hcdnf82jly92-lsyncd-2.2.2
```
