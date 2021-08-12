From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Thu, 12 Aug 2021 17:56:59 +0000
Message-ID: <46208.c897850395@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-897850395
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@logantalley I cannot reproduce this. I took the latest master commit and ran this and it worked:

```
$ nix --version
nix (Nix) 2.4pre20210601_5985b8b
$ NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/c87557a817a.tar.gz nix-shell r-test.nix
```
