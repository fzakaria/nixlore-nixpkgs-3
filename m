From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli53: 0.4.4 -> 0.8.12
Date: Sun, 19 Aug 2018 22:25:25 +0000
Message-ID: <44130.c414160312@nixpkgs.nixlore.dev>
In-Reply-To: <44130@nixpkgs.nixlore.dev>
References: <44130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44130#issuecomment-414160312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44130&attempt_id=1a108c33-29e8-4e8b-a67e-d48e54077dc3)

Attempted: cli53

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q5i96gxxnxcix65cr0bjv9g3ml6x6dyl-cli53-0.8.12-bin
shrinking /nix/store/q5i96gxxnxcix65cr0bjv9g3ml6x6dyl-cli53-0.8.12-bin/bin/cli53
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5i96gxxnxcix65cr0bjv9g3ml6x6dyl-cli53-0.8.12-bin/bin
patching script interpreter paths in /nix/store/q5i96gxxnxcix65cr0bjv9g3ml6x6dyl-cli53-0.8.12-bin
checking for references to /build in /nix/store/q5i96gxxnxcix65cr0bjv9g3ml6x6dyl-cli53-0.8.12-bin...
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
/nix/store/q5i96gxxnxcix65cr0bjv9g3ml6x6dyl-cli53-0.8.12-bin
```
