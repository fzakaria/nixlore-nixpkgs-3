From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.8.1 -> 0.9.0
Date: Sat, 04 Aug 2018 20:41:50 +0000
Message-ID: <44473.c410476322@nixpkgs.nixlore.dev>
In-Reply-To: <44473@nixpkgs.nixlore.dev>
References: <44473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44473#issuecomment-410476322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44473&attempt_id=a5f8a5da-7a9c-4d2b-9e37-1f7a6192f9fc)

Attempted: ripgrep

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0/man to /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0
shrinking /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0/bin/rg
gzipping man pages under /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0/bin
patching script interpreter paths in /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0
checking for references to /build in /nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0...
/nix/store/2g17dzsmh05gsdwsanm15s5h6xvidh14-ripgrep-0.9.0
```
