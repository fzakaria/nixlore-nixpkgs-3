From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkg: no space left on devace
Date: Fri, 08 Jan 2016 16:12:25 +0000
Message-ID: <12240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12240
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
project > nix-shell --show-trace --run 'zsh'
error: while evaluating the attribute ‘bundler’ of the derivation ‘holdem-0.1’ at /home/netsu/Projects/Holdem/default.nix:5:3:
while evaluating the attribute ‘ruby’ of the derivation ‘ruby-2.2.3-p0-bundler-2015-01-11’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/development/interpreters/ruby/gem.nix:23:3:
while evaluating the attribute ‘stdenv’ of the derivation ‘ruby-2.2.3-p0’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/development/interpreters/ruby/default.nix:38:9:
while evaluating the attribute ‘shell’ of the derivation ‘stdenv’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/stdenv/generic/default.nix:238:14:
while evaluating the attribute ‘shell’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/build-support/cc-wrapper/default.nix:38:10:
while evaluating the attribute ‘stdenv’ of the derivation ‘bash-4.3-p42’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/shells/bash/default.nix:15:3:
while evaluating the attribute ‘defaultNativeBuildInputs’ of the derivation ‘stdenv-linux-boot’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/stdenv/generic/default.nix:238:14:
while evaluating the attribute ‘stdenv’ of the derivation ‘xz-5.2.2’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/tools/compression/xz/default.nix:4:3:
writing to file: No space left on device
```

[Derivation](http://nixpaste.lbr.uno/z1NYFhlm)

...What did do I wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12240
