From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] travis: sudo: true, to gain 4G of RAM, as per @domenkozar suggestion to fix #24200
Date: Fri, 24 Mar 2017 16:51:23 +0000
Message-ID: <24258.c289078817@nixpkgs.nixlore.dev>
In-Reply-To: <24258@nixpkgs.nixlore.dev>
References: <24258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24258#issuecomment-289078817
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work again:

```
error: undefined variable ‘fetchPypi’ at /home/travis/build/NixOS/nixpkgs/pkgs/development/python-modules/btrees/default.nix:10:9
(use ‘--show-trace’ to show detailed location information)
```
