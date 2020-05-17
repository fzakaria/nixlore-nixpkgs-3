From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Sun, 17 May 2020 17:35:01 +0000
Message-ID: <84952.c629833472@nixpkgs.nixlore.dev>
In-Reply-To: <84952@nixpkgs.nixlore.dev>
References: <84952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952#issuecomment-629833472
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielfullmer Now it doesn't work, the tests doesn't build. But it's because of the reason I've mentioned above :-)

```
$ nix-build -A nixosTests.zoneminder
error: attribute 'enabledExtensions' missing, at /persistent/home/etu/code/nixpkgs/nixos/modules/services/misc/zoneminder.nix:288:52
(use '--show-trace' to show detailed location information)
```
