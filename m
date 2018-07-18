From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 19:24:28 +0000
Message-ID: <43745.c406045901@nixpkgs.nixlore.dev>
In-Reply-To: <43745@nixpkgs.nixlore.dev>
References: <43745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43745#issuecomment-406045901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43745&attempt_id=1c43f6b9-3003-4392-b4e5-64231a05afd3)

Attempted: npth

Partial log (click to expand)
```
make[1]: Leaving directory '/build/npth-1.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6
shrinking /nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6/lib/libnpth.so.0.1.2
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6/lib  /nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6/bin
patching script interpreter paths in /nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6
/nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6/bin/npth-config: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6...
/nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6
```
