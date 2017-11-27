From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-machine: 0.12.2 -> 0.13.0
Date: Mon, 27 Nov 2017 22:31:21 +0000
Message-ID: <32039.r79335554@nixpkgs.nixlore.dev>
In-Reply-To: <32039@nixpkgs.nixlore.dev>
References: <32039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32039#pullrequestreview-79335554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/xl2s0ray0wm507zbk971v6ff5x2v6y0d-machine-0.13.0.drv
these paths will be fetched (1.18 MiB download, 11.01 MiB unpacked):
  /nix/store/l44ym38mw83072wcgr5qgiivllfqbim6-source
copying path '/nix/store/l44ym38mw83072wcgr5qgiivllfqbim6-source' from 'https://cache.nixos.org'...
error: a 'x86_64-darwin' is required to build '/nix/store/xl2s0ray0wm507zbk971v6ff5x2v6y0d-machine-0.13.0.drv', but I am a 'x86_64-linux'
```
