From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.8.0 -> 0.9.1
Date: Thu, 03 May 2018 17:20:01 +0000
Message-ID: <39933.c386370655@nixpkgs.nixlore.dev>
In-Reply-To: <39933@nixpkgs.nixlore.dev>
References: <39933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39933#issuecomment-386370655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39933&attempt_id=e44fdfd0-eb19-4139-9916-7e45050add44)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/benchmark.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/gwcp1lvchlnhxmaqfvs3bp4f3ri98fkb-terraform-provider-ibm-0.9.1...
/nix/store/azbl5vjxf3yjsacghcc5jaq2j2yq4igj-terraform-provider-ibm-0.9.1-bin
```
