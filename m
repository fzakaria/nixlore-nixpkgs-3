From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable Chez Scheme on Darwin
Date: Wed, 29 Nov 2017 19:19:54 +0000
Message-ID: <32177.r79965735@nixpkgs.nixlore.dev>
In-Reply-To: <32177@nixpkgs.nixlore.dev>
References: <32177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32177#pullrequestreview-79965735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/02iy5ccnj9nyazda7x2pck4ciqf9lddl-chez-scheme-9.5-20171109.drv
these paths will be fetched (26.76 MiB download, 48.90 MiB unpacked):
  /nix/store/0x45qzbcdsrhjygm2ll68krlcikz609p-chezscheme-bc117fd
copying path '/nix/store/0x45qzbcdsrhjygm2ll68krlcikz609p-chezscheme-bc117fd' from 'https://cache.nixos.org'...
error: a 'x86_64-darwin' is required to build '/nix/store/02iy5ccnj9nyazda7x2pck4ciqf9lddl-chez-scheme-9.5-20171109.drv', but I am a 'x86_64-linux'
```
