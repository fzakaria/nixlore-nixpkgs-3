From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herwig 7.1.3
Date: Wed, 30 May 2018 21:23:52 +0000
Message-ID: <41283.c393324223@nixpkgs.nixlore.dev>
In-Reply-To: <41283@nixpkgs.nixlore.dev>
References: <41283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41283#issuecomment-393324223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41283&attempt_id=dbf3b9e9-915e-4c00-ab65-39367ee66bb9)

Attempted: herwig, thepeg

Partial log (click to expand)
```
shrinking /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/lib/Herwig/HwAnalysis.so.11.0.0
shrinking /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/lib/Herwig/HwJetsAnalysis.so.4.0.0
shrinking /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/lib/Herwig/HwSampling.so.6.0.0
shrinking /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/lib/Herwig/libHerwigAPI.so.2.0.0
shrinking /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/lib/Herwig/Herwig.so.24.0.0
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/lib  /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/bin
patching script interpreter paths in /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3
/nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3/bin/herwig-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/44s5dz9gw93dlxg3sn27zzg4cj3za2l1-herwig-7.1.3...
```
