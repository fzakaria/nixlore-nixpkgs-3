From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Mozilla sops to the latest version
Date: Wed, 21 Feb 2018 16:42:14 +0000
Message-ID: <35277.c367389300@nixpkgs.nixlore.dev>
In-Reply-To: <35277@nixpkgs.nixlore.dev>
References: <35277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35277#issuecomment-367389300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35277&attempt_id=41ac38b0-e82e-4398-a22f-f2d158dbe4aa)

Partial log (click to expand)
```
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/gopkg.in/urfave/cli.v1/autocomplete/bash_autocomplete: interpreter directive changed from " /bin/bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/yd74wxchvfif10i32z89f8ykg8bcmyyd-sops-3.0.2...
/nix/store/0vz123vx8minzn5i20wvccn0xsgrw8ls-sops-3.0.2-bin
```
