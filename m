From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable: error - disabled experimental feature
Date: Wed, 18 Mar 2020 15:00:38 +0000
Message-ID: <80332.c600673158@nixpkgs.nixlore.dev>
In-Reply-To: <80332@nixpkgs.nixlore.dev>
References: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332#issuecomment-600673158
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably 
```
${nix}/bin/nix ping-store --no-net
```
in `nixos/services/misc/nix-daemon.nix`.
