From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Thu, 23 Aug 2018 09:18:51 +0000
Message-ID: <45446.c415349724@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#issuecomment-415349724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45446&attempt_id=e3658884-0f06-4c2e-9c5f-191d69d6b9cc)

Attempted: LAStools, spdlib

Partial log (click to expand)
```
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spdmccgrd
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spddefheight
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spdinfo
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spdclassify
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spdelevation
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/lib  /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin
patching script interpreter paths in /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0
/nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spd-config: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0...
```
