From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.0.20 -> 5.1.2 (and guest additions)
Date: Mon, 12 Sep 2016 14:37:04 +0000
Message-ID: <17502.c246368010@nixpkgs.nixlore.dev>
In-Reply-To: <17502@nixpkgs.nixlore.dev>
References: <17502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17502#issuecomment-246368010
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig @peterhoeg I managed to build 5.1.2 without qt when I try it, I get:

```
$ VirtualBox --version
VirtualBox: cannot run `/nix/store/bvdl1l3zmpz7waddgvrhrqarwvp8igf3-virtualbox-5.1.2-4.6.7/libexec/virtualbox/VirtualBox': No such file or directory
```
