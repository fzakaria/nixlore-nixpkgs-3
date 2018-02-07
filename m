From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: 0.1.1 -> 0.1.2
Date: Wed, 07 Feb 2018 21:28:10 +0000
Message-ID: <34711.c363916611@nixpkgs.nixlore.dev>
In-Reply-To: <34711@nixpkgs.nixlore.dev>
References: <34711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34711#issuecomment-363916611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34711&attempt_id=74199c68-572f-4951-a157-7ccd7f66f85a)

Partial log (click to expand)
```
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/script/build-libgit2-static.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/script/install-libgit2.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/examples/test/test-rev-list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/appveyor-mingw.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/cibuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/coverity.sh: interpreter directive changed from "/bin/bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/install-deps-osx.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/dv36wjlfmzq2bdv99hylfy2rb3vganzq-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/tests/resources/template/hooks/update.sample: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/paj9zrniskgy6s14c3yff1xf72llavm0-grv-0.1.2-bin
```
