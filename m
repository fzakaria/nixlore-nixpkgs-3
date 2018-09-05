From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-smalltalk: fix build
Date: Wed, 05 Sep 2018 21:31:28 +0000
Message-ID: <46122.c418888280@nixpkgs.nixlore.dev>
In-Reply-To: <46122@nixpkgs.nixlore.dev>
References: <46122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46122#issuecomment-418888280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46122&attempt_id=039c7184-2a59-445c-92f0-b0a355ecb441)

Attempted: gnu-smalltalk

Partial log (click to expand)
```
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/urar: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/uar: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/patchfs: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/libexec/smalltalk/vfs/lslR: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/share/smalltalk/examples/xml.sed: interpreter directive changed from " /bin/sed -f" to "/nix/store/fsgavg2qz84pr86az19nlap7hg6qkq3q-gnused-4.5/bin/sed -f"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/share/smalltalk/examples/pepe.sed: interpreter directive changed from " /bin/sed -nf" to "/nix/store/fsgavg2qz84pr86az19nlap7hg6qkq3q-gnused-4.5/bin/sed -nf"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/share/smalltalk/examples/shell: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5/bin/gst-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5...
/nix/store/75ac2v9bxyljh0gb4lls5bx3ywkgn1f4-gnu-smalltalk-3.2.5
```
