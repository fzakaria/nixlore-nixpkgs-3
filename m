From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 30 Jan 2019 17:17:27 +0000
Message-ID: <42838.c459029437@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-459029437
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: while evaluating the attribute 'drvPath' at /home/ben/Documents/Projects/nixpkgs/lib/customisation.nix:149:7:
while evaluating the attribute 'configurePhase' of the derivation 'linux-4.14.87-153-armv7l-unknown-linux-gnueabihf' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:183:11:
while evaluating the attribute 'kernelConfig' of the derivation 'linux-config-4.14.87-153-armv7l-unknown-linux-gnueabihf' at /home/ben/Documents/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:183:11:
while evaluating 'kernelConfigFun' at /home/ben/Documents/Projects/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:85:21, called from /home/ben/Documents/Projects/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:97:20:
infinite recursion encountered, at /home/ben/Documents/Projects/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:77:17
```
