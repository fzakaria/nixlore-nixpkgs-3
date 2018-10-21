From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sun, 21 Oct 2018 16:29:57 +0000
Message-ID: <48734.c431683008@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-431683008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=f4af6c9b-8e6c-4006-a783-f1ff2548cbb1)

Attempted: cairo

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ng71fsb3pdgjvcrlplgkkgqbjdy278rz-cairo-1.16.0-dev/lib  /nix/store/ng71fsb3pdgjvcrlplgkkgqbjdy278rz-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/ng71fsb3pdgjvcrlplgkkgqbjdy278rz-cairo-1.16.0-dev
/nix/store/ng71fsb3pdgjvcrlplgkkgqbjdy278rz-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ng71fsb3pdgjvcrlplgkkgqbjdy278rz-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vk3a3h76lsbad86ciwqwfj2w22lcifs6-cairo-1.16.0-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vk3a3h76lsbad86ciwqwfj2w22lcifs6-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/vk3a3h76lsbad86ciwqwfj2w22lcifs6-cairo-1.16.0-devdoc...
/nix/store/hkssrza7dqmjrfyxmynapv0m47n3l8dc-cairo-1.16.0
```
