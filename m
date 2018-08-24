From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Fri, 24 Aug 2018 17:19:25 +0000
Message-ID: <33686.c415824735@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415824735
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Leaving this note here if anyone needs it.*

### Building the image

Checkout this branch, then at the root of nixpkgs

```
 $ nix-build nixos/release.nix -A iso_graphical
[...]
 $ ls -l result/iso/*.iso
-r--r--r-- 1 root root 1172307968 Dec 31  1969 result/iso/nixos-graphical-18.09pre130979.gfedcba-x86_64-linux.iso
```
