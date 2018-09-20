From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.0 -> 0.1.2307
Date: Thu, 20 Sep 2018 14:14:13 +0000
Message-ID: <46983.c423199267@nixpkgs.nixlore.dev>
In-Reply-To: <46983@nixpkgs.nixlore.dev>
References: <46983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46983#issuecomment-423199267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46983&attempt_id=e718002a-1908-4d3a-a983-150b54ae90a5)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qkd7g9qzrx924fqbgvy6miyjkgkqkadn-circleci-cli-0.1.2307-bin
shrinking /nix/store/qkd7g9qzrx924fqbgvy6miyjkgkqkadn-circleci-cli-0.1.2307-bin/bin/circleci-cli
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkd7g9qzrx924fqbgvy6miyjkgkqkadn-circleci-cli-0.1.2307-bin/bin
patching script interpreter paths in /nix/store/qkd7g9qzrx924fqbgvy6miyjkgkqkadn-circleci-cli-0.1.2307-bin
checking for references to /build in /nix/store/qkd7g9qzrx924fqbgvy6miyjkgkqkadn-circleci-cli-0.1.2307-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/qkd7g9qzrx924fqbgvy6miyjkgkqkadn-circleci-cli-0.1.2307-bin
```
