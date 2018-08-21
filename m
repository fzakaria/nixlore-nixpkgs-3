From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Tue, 21 Aug 2018 21:38:57 +0000
Message-ID: <45446.c414830388@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#issuecomment-414830388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45446&attempt_id=d2eed175-eaed-4fb4-af01-c8cba9c83052)

Attempted: LAStools, spdlib

Partial log (click to expand)
```
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spdtranslate
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/lib/libspdnn.so.1.0.0
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/lib/libspd.so.3.3.0
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/lib/libspdio.so.3.0.0
shrinking /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/lib/libspdalg.so.3.8.0
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/lib  /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin
patching script interpreter paths in /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0
/nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0/bin/spd-config: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9wpbc0n3fhfmcd96s6vfsbp7627vva6c-spdlib-3.3.0...
```
