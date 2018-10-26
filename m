From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperkey: 1.5 -> 1.6
Date: Fri, 26 Oct 2018 20:51:09 +0000
Message-ID: <49190.c433539710@nixpkgs.nixlore.dev>
In-Reply-To: <49190@nixpkgs.nixlore.dev>
References: <49190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49190#issuecomment-433539710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49190&attempt_id=e7d3c13e-d736-43b3-a690-b854ca716ab7)

Attempted: paperkey

Partial log (click to expand)
```
make[1]: Leaving directory '/build/paperkey-1.6/checks'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6
shrinking /nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6/bin/paperkey
gzipping man pages under /nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6/bin
patching script interpreter paths in /nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6
checking for references to /build in /nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6...
/nix/store/wsp3jl7f4ccfhhc7c6v2k79xnim9xd9s-paperkey-1.6
```
