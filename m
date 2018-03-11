From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufraw: fix build
Date: Sun, 11 Mar 2018 17:33:49 +0000
Message-ID: <36814.c372133193@nixpkgs.nixlore.dev>
In-Reply-To: <36814@nixpkgs.nixlore.dev>
References: <36814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36814#issuecomment-372133193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36814&attempt_id=0b133b2b-6764-4b9d-934f-b3c5f2bd71ca)

Attempted: ufraw

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22
shrinking /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22/bin/ufraw-batch
shrinking /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22/bin/ufraw
gzipping man pages under /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22/bin 
patching script interpreter paths in /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22
checking for references to /tmp/nix-build-ufraw-0.22.drv-0 in /nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22...
/nix/store/fjizqk9y5gffvhm74cjwc6nvwpg9dz6s-ufraw-0.22
```
