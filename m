From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdoc: init at 1.3.3
Date: Thu, 31 May 2018 15:48:29 +0000
Message-ID: <41315.c393577071@nixpkgs.nixlore.dev>
In-Reply-To: <41315@nixpkgs.nixlore.dev>
References: <41315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41315#issuecomment-393577071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41315&attempt_id=6065cacd-ebd2-4b3a-9d3b-d74bad5e2c73)

Attempted: scdoc

Partial log (click to expand)
```
install -Dm644 scdoc.1 /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3/share/man/man1/scdoc.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3
shrinking /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3/bin/scdoc
gzipping man pages under /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3/bin
patching script interpreter paths in /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3
checking for references to /build in /nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3...
/nix/store/sipx6qdvlvkxc9csnhv34fbfllpsafb8-scdoc-1.3.3
```
