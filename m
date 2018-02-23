From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sift: 0.8.0 -> 0.9.0
Date: Fri, 23 Feb 2018 04:34:21 +0000
Message-ID: <35376.c367907085@nixpkgs.nixlore.dev>
In-Reply-To: <35376@nixpkgs.nixlore.dev>
References: <35376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35376#issuecomment-367907085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35376&attempt_id=3d24062d-1274-46b0-b347-ac982b736d59)

Partial log (click to expand)
```
shrinking /nix/store/af99076hm2vr0a4l75d3cx75jpcsx9p4-sift-0.9.0-bin/bin/sift
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/af99076hm2vr0a4l75d3cx75jpcsx9p4-sift-0.9.0-bin/bin 
patching script interpreter paths in /nix/store/af99076hm2vr0a4l75d3cx75jpcsx9p4-sift-0.9.0-bin
checking for references to /tmp/nix-build-sift-0.9.0.drv-0 in /nix/store/af99076hm2vr0a4l75d3cx75jpcsx9p4-sift-0.9.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/r2sbbbxra13wzh6fvlwhb0alzcvhj76m-sift-0.9.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/r2sbbbxra13wzh6fvlwhb0alzcvhj76m-sift-0.9.0
checking for references to /tmp/nix-build-sift-0.9.0.drv-0 in /nix/store/r2sbbbxra13wzh6fvlwhb0alzcvhj76m-sift-0.9.0...
/nix/store/af99076hm2vr0a4l75d3cx75jpcsx9p4-sift-0.9.0-bin
```
