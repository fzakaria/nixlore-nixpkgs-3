From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Imager: init at 1.006
Date: Thu, 29 Nov 2018 15:08:26 +0000
Message-ID: <50620.c442867444@nixpkgs.nixlore.dev>
In-Reply-To: <50620@nixpkgs.nixlore.dev>
References: <50620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50620#issuecomment-442867444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50620&attempt_id=d2a63a62-54ba-4424-a695-0ca3f4075412)

Attempted: perlPackages.Imager

Partial log (click to expand)
```
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/diy8rvbrdhvw87a177rpnzb3nngzm6s0-perl5.28.0-Imager-1.006/lib
patching script interpreter paths in /nix/store/diy8rvbrdhvw87a177rpnzb3nngzm6s0-perl5.28.0-Imager-1.006
checking for references to /build in /nix/store/diy8rvbrdhvw87a177rpnzb3nngzm6s0-perl5.28.0-Imager-1.006...
shrinking RPATHs of ELF executables and libraries in /nix/store/zfv62d9m2z8a4jjg8qi7dha011prpx8b-perl5.28.0-Imager-1.006-devdoc
gzipping man pages under /nix/store/zfv62d9m2z8a4jjg8qi7dha011prpx8b-perl5.28.0-Imager-1.006-devdoc/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zfv62d9m2z8a4jjg8qi7dha011prpx8b-perl5.28.0-Imager-1.006-devdoc
checking for references to /build in /nix/store/zfv62d9m2z8a4jjg8qi7dha011prpx8b-perl5.28.0-Imager-1.006-devdoc...
/nix/store/diy8rvbrdhvw87a177rpnzb3nngzm6s0-perl5.28.0-Imager-1.006
```
