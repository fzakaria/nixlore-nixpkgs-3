From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Thu, 16 Aug 2018 18:11:08 +0000
Message-ID: <45083.c413636122@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413636122
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did `export NIX_PATH=nixpkgs=/path/to/git/checkout` as root and did run `nixos-rebuild switch` but I got the following error:

```
error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I), at /home/typetetris/repos/nixpkgs/nixos/default.nix:1:60
(use '--show-trace' to show detailed location information)
```
