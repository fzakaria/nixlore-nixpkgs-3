From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpa: 0.9.10 -> 0.10.0
Date: Wed, 17 Oct 2018 12:28:03 +0000
Message-ID: <48620.c430608232@nixpkgs.nixlore.dev>
In-Reply-To: <48620@nixpkgs.nixlore.dev>
References: <48620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48620#issuecomment-430608232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48620&attempt_id=c31cb03c-e1ac-4015-a799-7347f42624e1)

Attempted: gpa

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0
shrinking /nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0/bin/gpa
gzipping man pages under /nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0/share/man/
/nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0/bin
patching script interpreter paths in /nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0
checking for references to /build in /nix/store/w4qm8rqri6ydm5y6dxz9z6csnw5yl3xz-gpa-0.10.0...
```
