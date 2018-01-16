From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,clang}-{4,5}: don't rebuild entire projects just to get manpages
Date: Tue, 16 Jan 2018 19:56:40 +0000
Message-ID: <33948.c358085347@nixpkgs.nixlore.dev>
In-Reply-To: <33948@nixpkgs.nixlore.dev>
References: <33948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33948#issuecomment-358085347
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-)
```
$ nix build -f . llvm.man && cat ./result/nix-support/propagated-build-inputs 
/nix/store/sak99pxxw27vlczqfx71fz7sw9nyg4ps-ncurses-6.0-20171125-dev /nix/store/r2icacayl0prn5n65206x0bqx4idarpm-zlib-1.2.11-dev
```

EDIT: it probably doesn't much matter, as people aren't likely to use it without llvm itself...
