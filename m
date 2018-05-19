From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Fix darwin.
Date: Sat, 19 May 2018 11:13:39 +0000
Message-ID: <40752.c390397958@nixpkgs.nixlore.dev>
In-Reply-To: <40752@nixpkgs.nixlore.dev>
References: <40752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40752#issuecomment-390397958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40752&attempt_id=a906384d-3a41-43fc-9261-da9cfb25784e)

Attempted: alacritty

Partial log (click to expand)
```

test result: ok. 1 passed; 0 failed; 1 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ny85d94zmz1f3yb7agp4qnfgycjvns7y-alacritty-unstable-2018-04-16/bin
patching script interpreter paths in /nix/store/ny85d94zmz1f3yb7agp4qnfgycjvns7y-alacritty-unstable-2018-04-16
checking for references to /build in /nix/store/ny85d94zmz1f3yb7agp4qnfgycjvns7y-alacritty-unstable-2018-04-16...
/nix/store/ny85d94zmz1f3yb7agp4qnfgycjvns7y-alacritty-unstable-2018-04-16
```
