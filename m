From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcompris: 0.90 -> 0.91
Date: Thu, 14 Jun 2018 14:47:14 +0000
Message-ID: <42013.c397322390@nixpkgs.nixlore.dev>
In-Reply-To: <42013@nixpkgs.nixlore.dev>
References: <42013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42013#issuecomment-397322390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42013&attempt_id=49701622-7608-436b-80d2-afd3d7b7b780)

Attempted: gcompris

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/di4sm1nsx7zshk1n6njvnd07m0abj6cc-gcompris-0.91
shrinking /nix/store/di4sm1nsx7zshk1n6njvnd07m0abj6cc-gcompris-0.91/bin/.gcompris-qt-wrapped
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/di4sm1nsx7zshk1n6njvnd07m0abj6cc-gcompris-0.91/bin
patching script interpreter paths in /nix/store/di4sm1nsx7zshk1n6njvnd07m0abj6cc-gcompris-0.91
checking for references to /build in /nix/store/di4sm1nsx7zshk1n6njvnd07m0abj6cc-gcompris-0.91...
postPatchMkspecs
postPatchMkspecs
/nix/store/di4sm1nsx7zshk1n6njvnd07m0abj6cc-gcompris-0.91
```
