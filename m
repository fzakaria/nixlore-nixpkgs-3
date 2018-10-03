From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 18:29:36 +0000
Message-ID: <47778.c426746313@nixpkgs.nixlore.dev>
In-Reply-To: <47778@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#issuecomment-426746313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47778&attempt_id=363f3f27-e3cd-4644-98fa-a63fd996de2b)

Attempted: j

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807
shrinking /nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807/bin/libj.so
shrinking /nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807/bin/jconsole
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807/bin
patching script interpreter paths in /nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807
checking for references to /build in /nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807...
/nix/store/zcqrk76wh7j6s4ac97l6xahcpbrwbf67-j-807
```
