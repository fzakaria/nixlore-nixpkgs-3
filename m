From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.8.0 -> 1.8.1
Date: Sat, 27 Oct 2018 22:00:23 +0000
Message-ID: <49304.c433658463@nixpkgs.nixlore.dev>
In-Reply-To: <49304@nixpkgs.nixlore.dev>
References: <49304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49304#issuecomment-433658463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49304&attempt_id=abbe5814-e67e-4e0b-acc5-d066bca0e51a)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4m0cayw5g732zp4ylid6n0wq1xiyl2f-unbound-1.8.1-lib/lib
patching script interpreter paths in /nix/store/k4m0cayw5g732zp4ylid6n0wq1xiyl2f-unbound-1.8.1-lib
checking for references to /build in /nix/store/k4m0cayw5g732zp4ylid6n0wq1xiyl2f-unbound-1.8.1-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/7867z5lq7cpc2jdmfp8xbbh982sshf1l-unbound-1.8.1-man
gzipping man pages under /nix/store/7867z5lq7cpc2jdmfp8xbbh982sshf1l-unbound-1.8.1-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7867z5lq7cpc2jdmfp8xbbh982sshf1l-unbound-1.8.1-man
checking for references to /build in /nix/store/7867z5lq7cpc2jdmfp8xbbh982sshf1l-unbound-1.8.1-man...
/nix/store/mdprb6mvc8jwrj4s3dva4y7crb2yzwxw-unbound-1.8.1
```
