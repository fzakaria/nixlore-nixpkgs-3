From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smem: 1.4 -> 1.5
Date: Sat, 10 Nov 2018 19:27:38 +0000
Message-ID: <50206.c437613446@nixpkgs.nixlore.dev>
In-Reply-To: <50206@nixpkgs.nixlore.dev>
References: <50206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50206#issuecomment-437613446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50206&attempt_id=4b706340-4a8d-4ce9-8a0e-f6c959c8fdd3)

Attempted: smem

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5
shrinking /nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5/bin/smemcap
gzipping man pages under /nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5/bin
patching script interpreter paths in /nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5
/nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5/bin/smem: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5...
/nix/store/wlzgick6m65cas07fqbbr7fszn08k417-smem-1.5
```
