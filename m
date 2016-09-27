From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Tue, 27 Sep 2016 11:48:20 +0000
Message-ID: <17372.c249842466@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-249842466
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install a version of `binutils-raw` on Sierra for cross compiling, but got this:

```
unpacking source archive /nix/store/rxf5acfv3r1w5ax06dsffsnz5hxrr294-binutils-2.27.tar.bz2
/nix/store/b3skbm6gilyl7jizwn060s97l7m9kl92-stdenv-darwin-boot-4/setup: line 534: 50996 Illegal instruction: 4  tar xf "$fn"
do not know how to unpack source archive /nix/store/rxf5acfv3r1w5ax06dsffsnz5hxrr294-binutils-2.27.tar.bz2
builder for ‘/nix/store/0qjyzp87i8dnlqvvpqpmg7mw9lhrk07f-binutils-2.27-x86_64-none-elf.drv’ failed with exit code 1
```

This happens on a fresh install so I don't think removing nix store and reinstall would solve anything...
