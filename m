From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Tue, 26 May 2015 13:20:23 +0000
Message-ID: <7993.c105522603@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993#issuecomment-105522603
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman currently `extraFlags` is not an option for a container afaik. So we need to make that as an option?

```
$  sudo nixos-rebuild switch -I nixpkgs=~/repo/srcc/nixpkgs 
building Nix...
building the system configuration...
error: The option `containers.foo.extraFlags' defined in `/etc/nixos/configuration.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
```
