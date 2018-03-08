From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-nixos: init at 0.0.1
Date: Thu, 08 Mar 2018 22:00:20 +0000
Message-ID: <36569.c371639165@nixpkgs.nixlore.dev>
In-Reply-To: <36569@nixpkgs.nixlore.dev>
References: <36569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36569#issuecomment-371639165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36569&attempt_id=5dd6c77c-faa5-4afa-8c01-d50bdec9a6d2)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/changelog-links.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/travis-scripts/install.bash: interpreter directive changed from "/bin/bash -x" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -x"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/travis-scripts/run-tests.bash: interpreter directive changed from "/bin/bash -ex" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -ex"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/kqhw3xikic5pld60f0y8xaj08kaw54as-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/yw0n3rdq8i1qkd4gjbykiv1ijscnfcyw-terraform-provider-nixos-0.0.1-bin
```
