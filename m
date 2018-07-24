From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecr-credential-helper: init at 0.1.0
Date: Tue, 24 Jul 2018 17:14:26 +0000
Message-ID: <44050.c407482548@nixpkgs.nixlore.dev>
In-Reply-To: <44050@nixpkgs.nixlore.dev>
References: <44050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44050#issuecomment-407482548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44050&attempt_id=535b03c4-c3f6-4443-8aba-23d1e60d3ec9)

Attempted: amazon-ecr-credential-helper

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/skmfyw2h8lldq0fa0ks5d3yjkfkgsbgm-amazon-ecr-credential-helper-0.1.0-bin
shrinking /nix/store/skmfyw2h8lldq0fa0ks5d3yjkfkgsbgm-amazon-ecr-credential-helper-0.1.0-bin/bin/docker-credential-ecr-login
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/skmfyw2h8lldq0fa0ks5d3yjkfkgsbgm-amazon-ecr-credential-helper-0.1.0-bin/bin 
patching script interpreter paths in /nix/store/skmfyw2h8lldq0fa0ks5d3yjkfkgsbgm-amazon-ecr-credential-helper-0.1.0-bin
checking for references to /tmp/nix-build-amazon-ecr-credential-helper-0.1.0.drv-0 in /nix/store/skmfyw2h8lldq0fa0ks5d3yjkfkgsbgm-amazon-ecr-credential-helper-0.1.0-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/skmfyw2h8lldq0fa0ks5d3yjkfkgsbgm-amazon-ecr-credential-helper-0.1.0-bin
```
