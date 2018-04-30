From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.4 -> 1.4.1
Date: Mon, 30 Apr 2018 16:08:32 +0000
Message-ID: <39721.c385446496@nixpkgs.nixlore.dev>
In-Reply-To: <39721@nixpkgs.nixlore.dev>
References: <39721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39721#issuecomment-385446496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39721&attempt_id=66025e0d-385d-49a1-aa52-e23704a60eca)

Attempted: visualvm

Partial log (click to expand)
```
shrinking /nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1/profiler/lib/deployed/jdk16/linux/libprofilerinterface.so
shrinking /nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1/profiler/lib/deployed/jdk16/solaris-amd64/libprofilerinterface.so
shrinking /nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1/profiler/lib/deployed/jdk16/linux-arm/libprofilerinterface.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1/bin
patching script interpreter paths in /nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1
/nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1...
/nix/store/5vfv0z5w0g2hgcs9g9n0chxi8nwhnyw7-visualvm-1.4.1
```
