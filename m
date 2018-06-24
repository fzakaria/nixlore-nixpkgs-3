From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [18.03] geary: 0.12.1 -> 0.12.2
Date: Sun, 24 Jun 2018 22:16:17 +0000
Message-ID: <42402.c399791729@nixpkgs.nixlore.dev>
In-Reply-To: <42402@nixpkgs.nixlore.dev>
References: <42402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42402#issuecomment-399791729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42402&attempt_id=7427da2a-aeff-443a-ab97-e0dee2dce16d)

Attempted: gnome3.geary

Partial log (click to expand)
```
Wrapping program /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2/bin/geary-attach
shrinking RPATHs of ELF executables and libraries in /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2
shrinking /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2/lib/geary/web-extensions/libgeary-web-process.so
shrinking /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2/bin/.geary-wrapped
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2/lib  /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2/bin
patching script interpreter paths in /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2
/nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2/bin/.geary-attach-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2...
/nix/store/ylnnzsp9azywxwsy6bx0rd3cc027fgfb-geary-0.12.2
```
