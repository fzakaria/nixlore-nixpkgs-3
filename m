From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.1 -> 1.12.2
Date: Fri, 09 Nov 2018 21:51:55 +0000
Message-ID: <50071.c437506352@nixpkgs.nixlore.dev>
In-Reply-To: <50071@nixpkgs.nixlore.dev>
References: <50071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50071#issuecomment-437506352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50071&attempt_id=e3672f2d-de18-42a7-863c-60c5ed36ab75)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xkzx2sdn3qh4wm65bzk3pv6ahn72sq51-kubernetes-1.12.2-man
checking for references to /build in /nix/store/xkzx2sdn3qh4wm65bzk3pv6ahn72sq51-kubernetes-1.12.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/94lzwf1n58mdkmwx37c99f1vjv8288bw-kubernetes-1.12.2-pause
shrinking /nix/store/94lzwf1n58mdkmwx37c99f1vjv8288bw-kubernetes-1.12.2-pause/bin/pause
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94lzwf1n58mdkmwx37c99f1vjv8288bw-kubernetes-1.12.2-pause/bin
patching script interpreter paths in /nix/store/94lzwf1n58mdkmwx37c99f1vjv8288bw-kubernetes-1.12.2-pause
checking for references to /build in /nix/store/94lzwf1n58mdkmwx37c99f1vjv8288bw-kubernetes-1.12.2-pause...
/nix/store/awfs1zb6pl6mc5ww9hw29an620ck95fw-kubernetes-1.12.2
```
