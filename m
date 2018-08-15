From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Wed, 15 Aug 2018 01:13:38 +0000
Message-ID: <44896.c413064541@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#issuecomment-413064541
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 

In commit 2ae9907 I've added a test to make sure that the VirtualBox Extension Pack is successfully installed and can be used.

This test can be run like the following:

```sh
$ cd nixpkgs/nixos/tests/
$ nix-build virtualbox.nix -A enable-extension-pack
```

You can run all the virtualbox tests like the following:

```sh
$ nix-build virtualbox.nix
```
