From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.28.3 -> 0.29.1
Date: Thu, 08 Mar 2018 15:40:59 +0000
Message-ID: <36481.c371525424@nixpkgs.nixlore.dev>
In-Reply-To: <36481@nixpkgs.nixlore.dev>
References: <36481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36481#issuecomment-371525424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36481&attempt_id=03d86440-b290-44cf-8f21-24ee8aef0d84)

Partial log (click to expand)
```
github.com/google/cadvisor
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8zpvaz7imhsknld6d0qyykqw9b718lxi-cadvisor-0.29.1
shrinking /nix/store/8zpvaz7imhsknld6d0qyykqw9b718lxi-cadvisor-0.29.1/bin/cadvisor
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zpvaz7imhsknld6d0qyykqw9b718lxi-cadvisor-0.29.1/bin 
patching script interpreter paths in /nix/store/8zpvaz7imhsknld6d0qyykqw9b718lxi-cadvisor-0.29.1
checking for references to /tmp/nix-build-cadvisor-0.29.1.drv-0 in /nix/store/8zpvaz7imhsknld6d0qyykqw9b718lxi-cadvisor-0.29.1...
/nix/store/8zpvaz7imhsknld6d0qyykqw9b718lxi-cadvisor-0.29.1
```
