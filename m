From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add elfutils dev packages for libdw (and others)
Date: Wed, 22 Nov 2017 17:58:15 +0000
Message-ID: <31940.c346428379@nixpkgs.nixlore.dev>
In-Reply-To: <31940@nixpkgs.nixlore.dev>
References: <31940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31940#issuecomment-346428379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the header file:

```shell
$ find $(nix-build -A elfutils) -name libdw.h
/nix/store/bcndqr34jbc8kigxdk07afrg34kq2s99-elfutils-0.170/include/elfutils/libdw.h
```
