From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Sun, 28 Oct 2018 21:58:38 +0000
Message-ID: <49366.c433745326@nixpkgs.nixlore.dev>
In-Reply-To: <49366@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#issuecomment-433745326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49366&attempt_id=fd2bf51e-76c8-433e-a407-3e53f20a07b9)

Attempted: dydisnix

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/lib  /nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/bin
patching script interpreter paths in /nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0
/nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/bin/dydisnix-gendist: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/bin/dydisnix-augment-infra: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/bin/dydisnix-self-adapt: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/bin/dydisnix-xml: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0/bin/dydisnix-env: interpreter directive changed from "/bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0...
/nix/store/k6ysbi590dglr4kn0kb2sw5wf3y3q9d6-dydisnix-0.0
```
