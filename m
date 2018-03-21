From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exrdisplay: 2.2.0 -> 2.2.1
Date: Wed, 21 Mar 2018 06:28:38 +0000
Message-ID: <37536.c374844012@nixpkgs.nixlore.dev>
In-Reply-To: <37536@nixpkgs.nixlore.dev>
References: <37536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37536#issuecomment-374844012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37536&attempt_id=5cf30f78-5be1-4ab3-9a55-ba95aaec1a6c)

Attempted: exrdisplay

Partial log (click to expand)
```
make[2]: Leaving directory '/build/openexr_viewers-2.2.1'
make[1]: Leaving directory '/build/openexr_viewers-2.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0m7zzyxg5a6r8djs5k87zhqgsmrnf7gn-openexr_viewers-2.2.1
shrinking /nix/store/0m7zzyxg5a6r8djs5k87zhqgsmrnf7gn-openexr_viewers-2.2.1/bin/exrdisplay
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0m7zzyxg5a6r8djs5k87zhqgsmrnf7gn-openexr_viewers-2.2.1/bin
patching script interpreter paths in /nix/store/0m7zzyxg5a6r8djs5k87zhqgsmrnf7gn-openexr_viewers-2.2.1
checking for references to /build in /nix/store/0m7zzyxg5a6r8djs5k87zhqgsmrnf7gn-openexr_viewers-2.2.1...
/nix/store/0m7zzyxg5a6r8djs5k87zhqgsmrnf7gn-openexr_viewers-2.2.1
```
