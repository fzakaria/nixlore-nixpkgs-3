From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 10 Mar 2018 10:31:05 +0000
Message-ID: <36739.c372019822@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-372019822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36739&attempt_id=a6f060be-bb8d-4c05-8831-4c545d2dbe62)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/i1lrdlbs1rxz0yj17mz89dk9p8g3xs1p-kubernetes-1.9.1-man
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/i1lrdlbs1rxz0yj17mz89dk9p8g3xs1p-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/15ppabqh38ans9q5m7w98h8ph4i02sjc-kubernetes-1.9.1-pause
shrinking /nix/store/15ppabqh38ans9q5m7w98h8ph4i02sjc-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/15ppabqh38ans9q5m7w98h8ph4i02sjc-kubernetes-1.9.1-pause/bin 
patching script interpreter paths in /nix/store/15ppabqh38ans9q5m7w98h8ph4i02sjc-kubernetes-1.9.1-pause
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/15ppabqh38ans9q5m7w98h8ph4i02sjc-kubernetes-1.9.1-pause...
/nix/store/sd8p0qzddcj199cb1nvqh6dsx7cjzysb-kubernetes-1.9.1
```
