From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.15.0 -> 5.16.0
Date: Thu, 26 Apr 2018 19:17:06 +0000
Message-ID: <39542.c384759316@nixpkgs.nixlore.dev>
In-Reply-To: <39542@nixpkgs.nixlore.dev>
References: <39542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39542#issuecomment-384759316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39542&attempt_id=294eb1dc-5587-4158-b0d0-84603c1f0a06)

Attempted: insomnia

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0
shrinking /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/share/insomnia/insomnia
shrinking /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/lib/libffmpeg.so
shrinking /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/lib/libnode.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/lib  /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/bin
patching script interpreter paths in /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0
checking for references to /build in /nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0...
/nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0
```
