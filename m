From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] openmw: update hash missed in update to 0.43.0
Date: Wed, 01 Aug 2018 04:22:07 +0000
Message-ID: <44285.c409444679@nixpkgs.nixlore.dev>
In-Reply-To: <44285@nixpkgs.nixlore.dev>
References: <44285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44285#issuecomment-409444679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44285&attempt_id=30f510f3-e136-4cde-9499-3fa2e62017d9)

Attempted: openmw

Partial log (click to expand)
```
shrinking /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0/bin/openmw
shrinking /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0/bin/openmw-essimporter
shrinking /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0/bin/bsatool
shrinking /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0/bin/openmw-iniimporter
shrinking /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0/bin/openmw-wizard
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0/bin
patching script interpreter paths in /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0
checking for references to /build in /nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0...
/nix/store/803f8h7zy88hvsxa7i1acvxmvnavl87i-openmw-0.43.0
```
