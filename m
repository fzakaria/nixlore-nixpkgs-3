From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.40 -> 1.2.41
Date: Mon, 30 Apr 2018 22:47:31 +0000
Message-ID: <39765.c385551442@nixpkgs.nixlore.dev>
In-Reply-To: <39765@nixpkgs.nixlore.dev>
References: <39765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39765#issuecomment-385551442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39765&attempt_id=d8691b1f-e151-4371-b4bc-fffed7e8b239)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/lib  /nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/bin
patching script interpreter paths in /nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41
/nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/64gr0q5axywi4jrcbxzhcd463c7xfj08-kotlin-1.2.41
```
