From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.8 -> 0.5.9
Date: Thu, 20 Sep 2018 15:58:38 +0000
Message-ID: <47002.c423237731@nixpkgs.nixlore.dev>
In-Reply-To: <47002@nixpkgs.nixlore.dev>
References: <47002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47002#issuecomment-423237731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47002&attempt_id=63aa3cbd-0ed6-4de3-bd11-dde93c2ede24)

Attempted: libre

Partial log (click to expand)
```
install -m 0644 libre.pc /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9/lib/pkgconfig
install -m 0644 mk/re.mk /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9/share/re
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9
shrinking /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9/lib/libre.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9/lib
patching script interpreter paths in /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9
checking for references to /build in /nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9...
/nix/store/nnp2j46nmrg6w00v30y25wq8wjjhxa80-libre-0.5.9
```
