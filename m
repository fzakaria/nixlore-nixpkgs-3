From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabar: fix build
Date: Thu, 21 Jun 2018 22:02:47 +0000
Message-ID: <42346.c399257612@nixpkgs.nixlore.dev>
In-Reply-To: <42346@nixpkgs.nixlore.dev>
References: <42346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42346#issuecomment-399257612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42346&attempt_id=fb494a8d-deec-4d7f-81f9-df4d381a8fb8)

Attempted: yabar

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0
shrinking /nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0/bin/yabar
gzipping man pages under /nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0/bin
patching script interpreter paths in /nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0
checking for references to /build in /nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0...
/nix/store/ll23f180rfyi5wgfy8na2ndycvkrbp8k-yabar-0.4.0
```
