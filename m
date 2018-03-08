From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-nixos: init at 0.0.1
Date: Thu, 08 Mar 2018 22:00:42 +0000
Message-ID: <36569.c371639286@nixpkgs.nixlore.dev>
In-Reply-To: <36569@nixpkgs.nixlore.dev>
References: <36569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36569#issuecomment-371639286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36569&attempt_id=78d24725-8bfb-4854-827f-d30b9735bac1)

Partial log (click to expand)
```
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/changelog-links.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/travis-scripts/install.bash: interpreter directive changed from "/bin/bash -x" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -x"
/nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/travis-scripts/run-tests.bash: interpreter directive changed from "/bin/bash -ex" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -ex"
checking for references to /build in /nix/store/a33vf9k55fm74bcy4f3ks8lifzqcxcjx-terraform-provider-nixos-0.0.1...
/nix/store/wj607dhvdbik102afkg7lz3g8z3llqzq-terraform-provider-nixos-0.0.1-bin
```
