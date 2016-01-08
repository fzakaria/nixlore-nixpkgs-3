From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: no space left on devace
Date: Fri, 08 Jan 2016 16:56:40 +0000
Message-ID: <12240.c170054587@nixpkgs.nixlore.dev>
In-Reply-To: <12240@nixpkgs.nixlore.dev>
References: <12240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12240#issuecomment-170054587
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It, looks like you run out of disk space on your devace :D

V pet., 8. jan. 2016 5:12 pop. je oseba Netsu notifications@github.com
napisala:

> project > nix-shell --show-trace --run 'zsh'
> error: while evaluating the attribute ‘bundler’ of the derivation ‘holdem-0.1’ at /home/netsu/Projects/Holdem/default.nix:5:3:
> while evaluating the attribute ‘ruby’ of the derivation ‘ruby-2.2.3-p0-bundler-2015-01-11’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/development/interpreters/ruby/gem.nix:23:3:
> while evaluating the attribute ‘stdenv’ of the derivation ‘ruby-2.2.3-p0’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/development/interpreters/ruby/default.nix:38:9:
> while evaluating the attribute ‘shell’ of the derivation ‘stdenv’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/stdenv/generic/default.nix:238:14:
> while evaluating the attribute ‘shell’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/build-support/cc-wrapper/default.nix:38:10:
> while evaluating the attribute ‘stdenv’ of the derivation ‘bash-4.3-p42’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/shells/bash/default.nix:15:3:
> while evaluating the attribute ‘defaultNativeBuildInputs’ of the derivation ‘stdenv-linux-boot’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/stdenv/generic/default.nix:238:14:
> while evaluating the attribute ‘stdenv’ of the derivation ‘xz-5.2.2’ at /nix/store/plmwmzd5v036r41bah692qn9yasa4xil-nixos-16.03pre73316.93d8671/nixos/pkgs/tools/compression/xz/default.nix:4:3:
> writing to file: No space left on device
> 
> Derivation http://nixpaste.lbr.uno/z1NYFhlm
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/12240.
