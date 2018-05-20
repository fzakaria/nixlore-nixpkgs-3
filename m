From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.6 -> 0.11.7
Date: Sun, 20 May 2018 19:26:03 +0000
Message-ID: <40819.c390505161@nixpkgs.nixlore.dev>
In-Reply-To: <40819@nixpkgs.nixlore.dev>
References: <40819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40819#issuecomment-390505161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40819&attempt_id=a3f908f9-0bf2-49ab-92cf-7c0a167feba2)

Attempted: terragrunt

The following builds were skipped because they don't evaluate on x86_64-darwin: terraform0_11, terraform0_11-full

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mjhlpdi2bkyxm77s0g12i02i1j0ha37-terragrunt-0.14.6-bin/bin
patching script interpreter paths in /nix/store/3mjhlpdi2bkyxm77s0g12i02i1j0ha37-terragrunt-0.14.6-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9iqh8d08qrvpbq76cmhniqy11mcc7hkd-terragrunt-0.14.6
/nix/store/9iqh8d08qrvpbq76cmhniqy11mcc7hkd-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/testdata/test_sigint_wait.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/9iqh8d08qrvpbq76cmhniqy11mcc7hkd-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/testdata/test_exit_code.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/9iqh8d08qrvpbq76cmhniqy11mcc7hkd-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/testdata/test_sigint_multiple.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/9iqh8d08qrvpbq76cmhniqy11mcc7hkd-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/3mjhlpdi2bkyxm77s0g12i02i1j0ha37-terragrunt-0.14.6-bin
```
