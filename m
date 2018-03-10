From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarp: 2.3.68 -> 2.3.70.2
Date: Sat, 10 Mar 2018 18:40:14 +0000
Message-ID: <36726.c372053889@nixpkgs.nixlore.dev>
In-Reply-To: <36726@nixpkgs.nixlore.dev>
References: <36726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36726#issuecomment-372053889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36726&attempt_id=07ad2294-4528-4e9d-b8eb-5c0e0cb877fd)

Attempted: yarp

Partial log (click to expand)
```
shrinking /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib/libYARP_name.so.2.3.70.2
shrinking /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib/libYARP_OS.so.2.3.70.2
shrinking /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib/libyarpc.so
shrinking /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib/libYARP_dev.so.2.3.70.2
shrinking /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib/libYARP_sig.so.2.3.70.2
shrinking /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib/libYARP_gsl.so.2.3.70.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/lib  /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2/bin 
patching script interpreter paths in /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2
checking for references to /tmp/nix-build-yarp-2.3.70.2.drv-0 in /nix/store/bp68k0rdxw13rxgy93lqlqmrmprz272g-yarp-2.3.70.2...
```
