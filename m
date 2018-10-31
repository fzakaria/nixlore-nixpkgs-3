From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Wed, 31 Oct 2018 07:06:19 +0000
Message-ID: <49366.c434583026@nixpkgs.nixlore.dev>
In-Reply-To: <49366@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#issuecomment-434583026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49366&attempt_id=4a2c87b1-8ad4-4c08-8c0f-30d37e129736)

Attempted: dydisnix

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/lib  /nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/bin
patching script interpreter paths in /nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26
/nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/bin/dydisnix-gendist: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/bin/dydisnix-self-adapt: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/bin/dydisnix-env: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/bin/dydisnix-xml: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26/bin/dydisnix-augment-infra: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26...
/nix/store/8wra8kwrgvb2gmdspqcc0dimqi4iz6gl-dydisnix-unstable-2018-04-26
```
