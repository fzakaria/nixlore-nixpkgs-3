From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 10 Mar 2018 10:28:04 +0000
Message-ID: <36739.c372019629@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-372019629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36739&attempt_id=2f198c97-1d82-424c-b3cf-771033abfe37)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/51dkzn81v1vrq9gskhmnrb492lmyf8ik-kubernetes-1.9.1-man
checking for references to /build in /nix/store/51dkzn81v1vrq9gskhmnrb492lmyf8ik-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/2da4q1rj48fb4mijbz2nhsc1qdzgi4sh-kubernetes-1.9.1-pause
shrinking /nix/store/2da4q1rj48fb4mijbz2nhsc1qdzgi4sh-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2da4q1rj48fb4mijbz2nhsc1qdzgi4sh-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/2da4q1rj48fb4mijbz2nhsc1qdzgi4sh-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/2da4q1rj48fb4mijbz2nhsc1qdzgi4sh-kubernetes-1.9.1-pause...
/nix/store/6brs1vngnmwlf3ybkj48q37r3rmm4npa-kubernetes-1.9.1
```
