From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.03 -> 2.14
Date: Fri, 09 Nov 2018 13:38:35 +0000
Message-ID: <50020.c437361873@nixpkgs.nixlore.dev>
In-Reply-To: <50020@nixpkgs.nixlore.dev>
References: <50020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50020#issuecomment-437361873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50020&attempt_id=58cf9bf4-172f-465f-9c7c-5822c6addc74)

Attempted: nasm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14
shrinking /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14/bin/ndisasm
shrinking /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14/bin/nasm
gzipping man pages under /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14/bin
patching script interpreter paths in /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14
checking for references to /build in /nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14...
/nix/store/gd12zfphf8v9xx95sb3hcikqlng4893z-nasm-2.14
```
