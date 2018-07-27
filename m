From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 20:38:04 +0000
Message-ID: <44164.c408532452@nixpkgs.nixlore.dev>
In-Reply-To: <44164@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#issuecomment-408532452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44164&attempt_id=b4afecd0-4f4d-4a51-a943-3e0848436cd5)

Attempted: llvm-manpages

Partial log (click to expand)
```
-- Installing: /nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2/share/man/man1/llvm-stress.1
-- Installing: /nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2/share/man/man1/llvm-symbolizer.1
-- Installing: /nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2/share/man/man1/opt.1
-- Installing: /nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2/share/man/man1/tblgen.1
make: Leaving directory '/private/tmp/nix-build-llvm-manpages-5.0.2.drv-0/llvm/build/docs'
post-installation fixup
gzipping man pages under /nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2/share/man/
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2
/nix/store/nxhby5bw38ccbvybq48ayx7d19md3h9a-llvm-manpages-5.0.2
```
