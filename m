From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Imager: init at 1.006
Date: Thu, 29 Nov 2018 15:08:20 +0000
Message-ID: <50620.c442867412@nixpkgs.nixlore.dev>
In-Reply-To: <50620@nixpkgs.nixlore.dev>
References: <50620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50620#issuecomment-442867412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50620&attempt_id=e6a8c082-bd29-41cc-9e17-7200405e0b0a)

Attempted: perlPackages.Imager

Partial log (click to expand)
```
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ir22m1hg4bwd1li3b2npn2kfcj2yn03i-perl5.28.0-Imager-1.006/lib
patching script interpreter paths in /nix/store/ir22m1hg4bwd1li3b2npn2kfcj2yn03i-perl5.28.0-Imager-1.006
checking for references to /build in /nix/store/ir22m1hg4bwd1li3b2npn2kfcj2yn03i-perl5.28.0-Imager-1.006...
shrinking RPATHs of ELF executables and libraries in /nix/store/5r1w28ya8p70pflg2d67ayz6mnp85d5l-perl5.28.0-Imager-1.006-devdoc
gzipping man pages under /nix/store/5r1w28ya8p70pflg2d67ayz6mnp85d5l-perl5.28.0-Imager-1.006-devdoc/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5r1w28ya8p70pflg2d67ayz6mnp85d5l-perl5.28.0-Imager-1.006-devdoc
checking for references to /build in /nix/store/5r1w28ya8p70pflg2d67ayz6mnp85d5l-perl5.28.0-Imager-1.006-devdoc...
/nix/store/ir22m1hg4bwd1li3b2npn2kfcj2yn03i-perl5.28.0-Imager-1.006
```
