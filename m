From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptly: 1.1.1 -> 1.2.0
Date: Mon, 26 Feb 2018 09:28:11 +0000
Message-ID: <35501.c368439348@nixpkgs.nixlore.dev>
In-Reply-To: <35501@nixpkgs.nixlore.dev>
References: <35501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35501#issuecomment-368439348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35501&attempt_id=fa196a51-cc24-48ac-b21d-8395ae590773)

Partial log (click to expand)
```
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/github.com/jlaffaye/ftp/.travis/prepare.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/github.com/ncw/swift/travis_realserver.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/gfb4ssmq5lsd6njq9rd0ncg43c2qaa6h-aptly-1.2.0...
/nix/store/za1knjkcz2fym92js9f3bxz4rajxif3y-aptly-1.2.0-bin
```
