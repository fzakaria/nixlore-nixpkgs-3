From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: init at 0.8.0
Date: Fri, 27 Apr 2018 18:36:34 +0000
Message-ID: <39620.c385057718@nixpkgs.nixlore.dev>
In-Reply-To: <39620@nixpkgs.nixlore.dev>
References: <39620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39620#issuecomment-385057718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39620&attempt_id=074998b4-a1a8-44f2-8e6c-23cc91506678)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/benchmark.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1cfrd1j7rani9ai0l2da69z1pjhijx38-terraform-provider-ibm-0.8.0...
/nix/store/6w77332zbvd815v9qzhq33nhj4yh6cj7-terraform-provider-ibm-0.8.0-bin
```
