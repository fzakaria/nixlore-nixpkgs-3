From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.7 -> 6.4.8
Date: Fri, 18 May 2018 15:20:27 +0000
Message-ID: <40696.c390241542@nixpkgs.nixlore.dev>
In-Reply-To: <40696@nixpkgs.nixlore.dev>
References: <40696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40696#issuecomment-390241542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40696&attempt_id=ad2b9e09-4970-41d0-b8e7-1d0c5eacbff1)

Attempted: yarp

Partial log (click to expand)
```
shrinking /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib/libyarpmod.so
shrinking /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib/libYARP_gsl.so.2.3.70.2
shrinking /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib/libyarpc.so
shrinking /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib/libYARP_dev.so.2.3.70.2
shrinking /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib/libYARP_init.so.2.3.70.2
shrinking /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib/libYARP_name.so.2.3.70.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/lib  /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2/bin
patching script interpreter paths in /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2
checking for references to /build in /nix/store/906g18rybq303vj404yfc229lskh0n54-yarp-2.3.70.2...
```
