From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.0.0 -> 1.1.0
Date: Thu, 18 Oct 2018 06:10:50 +0000
Message-ID: <48653.c430886933@nixpkgs.nixlore.dev>
In-Reply-To: <48653@nixpkgs.nixlore.dev>
References: <48653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48653#issuecomment-430886933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48653&attempt_id=9625a5b1-ce8d-40bf-b102-07ffb42dcd67)

Attempted: why3

Partial log (click to expand)
```
shrinking /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/lib/why3/plugins/python.cmxs
shrinking /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/lib/why3/plugins/tptp.cmxs
shrinking /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/lib/why3/plugins/dimacs.cmxs
shrinking /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/lib/why3/plugins/genequlin.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/lib  /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/bin
patching script interpreter paths in /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0
/nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0/lib/why3/why3-call-pvs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0...
/nix/store/7qcxfs8sxr8751yshdc0gyc8vnqb4c98-why3-1.1.0
```
