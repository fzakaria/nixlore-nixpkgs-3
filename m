From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diffoscope: 29 -> 44
Date: Fri, 01 Jan 2016 08:28:04 +0000
Message-ID: <11992.c168291702@nixpkgs.nixlore.dev>
In-Reply-To: <11992@nixpkgs.nixlore.dev>
References: <11992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11992#issuecomment-168291702
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I wanted to try this, but the closure... it wants > 2.5 GB of new packages installed! The collection of compilers is really impressive:

```
47160   /nix/store/pcmmfcn0f8wpbn2lsj27z1zdaizs186p-perl-5.20.3
51748   /nix/store/y4f8fr5nqizn5ii9vp5wwj0wwlkmds33-python-2.7.11
61576   /nix/store/5a4ixyqczpnpqfcwjl4mgkds28hn9cjm-python3-3.4.3
79480   /nix/store/a5f56ipqjmkjnf4xrv19368k2hcv3dp8-openjdk-7u91b01
89756   /nix/store/9v4rwdywv1a5rnk5nz7akkl7lsxq8yrm-openjdk-7u91b01-jre
100564  /nix/store/rpdv6pi9z5dq7mcfh3rsavx0aixvcgl1-gcc-4.9.3
192128  /nix/store/x17j0g3kj4bg32cmrffyiaqx8r7n88vl-gcj-4.9.3
237300  /nix/store/7bkbyd2vi2h618k3gp86q8qbg1zb5bj9-fpc-2.6.4
324884  /nix/store/g8xpgyf6gszj1v032swvvb9kbb7sgqsc-mono-4.0.4.1
1026248 /nix/store/r77siffpvl6a7y9z6d1ql6swimk0s6pn-ghc-7.10.3
```
