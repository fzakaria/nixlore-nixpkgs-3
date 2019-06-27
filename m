From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.20 -> 0.4.21 (module, drop deps.nix)
Date: Thu, 27 Jun 2019 02:49:03 +0000
Message-ID: <62917.c506135045@nixpkgs.nixlore.dev>
In-Reply-To: <62917@nixpkgs.nixlore.dev>
References: <62917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62917#issuecomment-506135045
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build error for modules here.
```sh
go: finding github.com/go-toolsmith/astcast v0.0.0-20181028201508-b7a89ed70af1
go: error loading module requirements
builder for '/nix/store/00qvnbnjd2w86jpqvgj79gzxji6swjy2-ipfs-0.4.21-go-modules.drv' failed with exit code 1
```
