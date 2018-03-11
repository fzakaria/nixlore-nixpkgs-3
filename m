From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vale: init at 0.10.1
Date: Sun, 11 Mar 2018 13:38:48 +0000
Message-ID: <36775.c372116282@nixpkgs.nixlore.dev>
In-Reply-To: <36775@nixpkgs.nixlore.dev>
References: <36775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36775#issuecomment-372116282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36775&attempt_id=2204eeaa-3ac2-4a8f-b2ae-877580c97340)

Attempted: vale

Partial log (click to expand)
```
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/github.com/gobwas/glob/bench.sh: interpreter directive changed from " /bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/github.com/jdkato/regexp/export.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/h1zky3ammj76ksy7qzpvw17fwhz3ff4s-vale-0.10.1...
/nix/store/3plgfkvvfvvkfd84rjrzjics25l7770b-vale-0.10.1-bin
```
