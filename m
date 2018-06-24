From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 1.6.3 -> 1.6.5
Date: Sun, 24 Jun 2018 19:59:30 +0000
Message-ID: <42369.c399783264@nixpkgs.nixlore.dev>
In-Reply-To: <42369@nixpkgs.nixlore.dev>
References: <42369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42369#issuecomment-399783264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42369&attempt_id=30904cb4-2824-4d77-a53d-c727e919986c)

Attempted: php70Packages.composer, php71Packages.composer, php72Packages.composer, php56Packages.composer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/na322ym5hqqarzkgglh2pbc1dgnp9fmz-composer-1.6.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/na322ym5hqqarzkgglh2pbc1dgnp9fmz-composer-1.6.5/libexec  /nix/store/na322ym5hqqarzkgglh2pbc1dgnp9fmz-composer-1.6.5/bin
patching script interpreter paths in /nix/store/na322ym5hqqarzkgglh2pbc1dgnp9fmz-composer-1.6.5
checking for references to /build in /nix/store/na322ym5hqqarzkgglh2pbc1dgnp9fmz-composer-1.6.5...
/nix/store/r52f6bwmldyhh8fqvik0g1vd54ykdsjg-composer-1.6.5
/nix/store/8ck0xjr3wwqvi68y4g0ji7kn817kgzrn-composer-1.6.5
/nix/store/na322ym5hqqarzkgglh2pbc1dgnp9fmz-composer-1.6.5
/nix/store/knyn26yj89zvhrdlsxqk8zrphiw3byik-composer-1.6.5
```
