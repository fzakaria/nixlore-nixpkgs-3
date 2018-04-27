From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: init at 0.8.0
Date: Fri, 27 Apr 2018 18:40:11 +0000
Message-ID: <39620.c385058637@nixpkgs.nixlore.dev>
In-Reply-To: <39620@nixpkgs.nixlore.dev>
References: <39620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39620#issuecomment-385058637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39620&attempt_id=0973f44c-062d-4220-9804-b8972a3ca6bb)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/changelog-link.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/benchmark.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/i3rw0d21vviaq7cwdqzsn4c69bsk6r1j-terraform-provider-ibm-0.8.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/m7pzbh094870as5xhgw3yp81mfmk50ia-terraform-provider-ibm-0.8.0-bin
```
