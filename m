From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vifm: 0.9.1 -> 0.10
Date: Sun, 18 Nov 2018 06:52:08 +0000
Message-ID: <50544.c439671986@nixpkgs.nixlore.dev>
In-Reply-To: <50544@nixpkgs.nixlore.dev>
References: <50544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50544#issuecomment-439671986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50544&attempt_id=b65d2b0b-2e0b-410f-87cc-545fdb243f63)

Attempted: vifm

Partial log (click to expand)
```
shrinking /nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10/bin/vifm
gzipping man pages under /nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10/bin
patching script interpreter paths in /nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10
/nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10/share/vifm/vifm-media: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10/bin/vifm-pause: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10/bin/vifm-screen-split: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10...
/nix/store/a8qrbxxn7gnghw56mxgxq9bl9jfhkhpy-vifm-0.10
```
