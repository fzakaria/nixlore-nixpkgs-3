From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: 2.6.0c -> 2.6.1a
Date: Thu, 06 Sep 2018 18:14:29 +0000
Message-ID: <46176.c419191453@nixpkgs.nixlore.dev>
In-Reply-To: <46176@nixpkgs.nixlore.dev>
References: <46176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46176#issuecomment-419191453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46176&attempt_id=7c2ffc75-f04b-4e0b-a3cb-50b46ef64ed9)

Attempted: star

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a
shrinking /nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a/bin/STARlong
shrinking /nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a/bin/STAR
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a/bin
patching script interpreter paths in /nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a
checking for references to /build in /nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a...
/nix/store/cfb6b8cb7ipj6r5ww3jd1yjscn0xvq6i-star-2.6.1a
```
