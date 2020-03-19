From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds fails to build
Date: Thu, 19 Mar 2020 08:06:10 +0000
Message-ID: <82640.c601042026@nixpkgs.nixlore.dev>
In-Reply-To: <82640@nixpkgs.nixlore.dev>
References: <82640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82640#issuecomment-601042026
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that these derivations _are_ on the nix cache
```
copying path '/nix/store/fyd3nk6aqh3rlwgij6dy6zlm30gdl1g7-adv_cmds-osx-10.5.8-locale' from 'https://cache.nixos.org'...
```
so it used to build at some point in the past.
