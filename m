From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 20171101 (Sulfur) -> 20180502 (Chlorine)
Date: Wed, 22 Aug 2018 09:21:41 +0000
Message-ID: <45455.c414969429@nixpkgs.nixlore.dev>
In-Reply-To: <45455@nixpkgs.nixlore.dev>
References: <45455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45455#issuecomment-414969429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45455&attempt_id=445fbf06-be43-4c36-8a99-f32f68bcce63)

Attempted: framac

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502/lib  /nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502/bin
patching script interpreter paths in /nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502
/nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502/bin/e-acsl-gcc.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh -e"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502/share/frama-c/analysis-scripts/parse-coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502/share/frama-c/analysis-scripts/cmd-dep.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/1z5wfdc8v5r6cvm55pjmkg8m12cl3kvq-frama-c-20180502
```
