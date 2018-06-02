From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-audit: init at 0.1
Date: Sat, 02 Jun 2018 17:49:45 +0000
Message-ID: <41370.c394104775@nixpkgs.nixlore.dev>
In-Reply-To: <41370@nixpkgs.nixlore.dev>
References: <41370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41370#issuecomment-394104775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41370&attempt_id=07889f3c-e1f0-4c70-8996-e4cc72d27e4a)

Attempted: passExtensions.pass-audit

Partial log (click to expand)
```
pass-audit is installed succesfully

post-installation fixup
gzipping man pages under /nix/store/cja68sm0blisl8sdbgdvbx3bs1hzvajj-pass-audit-0.1/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cja68sm0blisl8sdbgdvbx3bs1hzvajj-pass-audit-0.1/lib
patching script interpreter paths in /nix/store/cja68sm0blisl8sdbgdvbx3bs1hzvajj-pass-audit-0.1
/nix/store/cja68sm0blisl8sdbgdvbx3bs1hzvajj-pass-audit-0.1/lib/password-store/audit/audit.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/zs1nwq46cxjbj1wyhgvh4f2f1bkb53h5-python3-3.6.5-env/bin/python3"
/nix/store/cja68sm0blisl8sdbgdvbx3bs1hzvajj-pass-audit-0.1/lib/password-store/extensions/audit.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/cja68sm0blisl8sdbgdvbx3bs1hzvajj-pass-audit-0.1
```
