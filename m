From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sat, 11 Jun 2016 15:53:07 +0000
Message-ID: <14753.c225371222@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-225371222
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was re-testing locally by building one of the NixOS tests:

```
$ cd /path/to/nixpkgs/work/tree
$ nix-build nixos/release-combined.nix -A nixos.tests.installer.simple.x86_64-linux -Q
```
