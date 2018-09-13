From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Thu, 13 Sep 2018 11:43:11 +0000
Message-ID: <44135.c420977818@nixpkgs.nixlore.dev>
In-Reply-To: <44135@nixpkgs.nixlore.dev>
References: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135#issuecomment-420977818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be even simplified:

```console
$ nix-shell -p '(nixos{}).nixos-rebuild'
```
