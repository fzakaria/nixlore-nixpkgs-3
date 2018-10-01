From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: init at 1.8.0
Date: Mon, 01 Oct 2018 21:53:30 +0000
Message-ID: <47605.c426076398@nixpkgs.nixlore.dev>
In-Reply-To: <47605@nixpkgs.nixlore.dev>
References: <47605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47605#issuecomment-426076398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47605&attempt_id=d9ea7441-2296-4427-a207-7e02366e82b8)

Attempted: stern

Partial log (click to expand)
```
github.com/wercker/stern
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fwhzjfh19ydaig455h1ikgi0jdpg2yfq-stern-1.8.0-bin
shrinking /nix/store/fwhzjfh19ydaig455h1ikgi0jdpg2yfq-stern-1.8.0-bin/bin/stern
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwhzjfh19ydaig455h1ikgi0jdpg2yfq-stern-1.8.0-bin/bin
patching script interpreter paths in /nix/store/fwhzjfh19ydaig455h1ikgi0jdpg2yfq-stern-1.8.0-bin
checking for references to /build in /nix/store/fwhzjfh19ydaig455h1ikgi0jdpg2yfq-stern-1.8.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
