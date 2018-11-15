From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 20:22:04 +0000
Message-ID: <50382.c439177268@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-439177268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50382&attempt_id=1814b0c1-cc95-4779-a5c5-6689fa77865d)

Attempted: python, spruned

Partial log (click to expand)
```
/build/spruned-0.0.4b4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4/lib  /nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4/bin
patching script interpreter paths in /nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4
checking for references to /build in /nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4...
wrapping `/nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4/bin/spruned'...
/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15
/nix/store/h4hvc15idnpmyc8agsqpyx7zi9388kgf-spruned-0.0.4b4
```
