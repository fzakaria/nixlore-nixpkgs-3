From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0.6.3
Date: Fri, 11 Aug 2017 16:56:14 +0000
Message-ID: <28147.c321864970@nixpkgs.nixlore.dev>
In-Reply-To: <28147@nixpkgs.nixlore.dev>
References: <28147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28147#issuecomment-321864970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build with the following error on Linux:

```
patching sources
configuring
no configure script, doing nothing
building
releases/rebol-core/
releases/rebol-core/rebol
releases/rebol-core/about.txt
/nix/store/xa5a2jlryx7mwadpxg0zgn83rpf66qxy-stdenv/setup: line 985: ./rebol/releases/rebol-core/rebol: No such file or directory
builder for _/nix/store/nw5b4nmsndyxkcs5iwvvkbdm0fj14w1k-red-0.6.3.drv_ failed with exit code 127
error: build of _/nix/store/nw5b4nmsndyxkcs5iwvvkbdm0fj14w1k-red-0.6.3.drv_ failed
/home/joerg/.nix-profile/bin/nix-shell: failed to build all dependencies
```
