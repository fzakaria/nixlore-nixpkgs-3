From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some GHCJS libraries so that they compile (reflex, reflex-dom)
Date: Wed, 30 Sep 2015 02:10:51 +0000
Message-ID: <10044.c144258725@nixpkgs.nixlore.dev>
In-Reply-To: <10044@nixpkgs.nixlore.dev>
References: <10044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10044#issuecomment-144258725
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize I'm a little late to the party here, but for what it's worth I can confirm that this works. Thanks!

```
$ nix-shell -p haskell.packages.ghcjs.reflex -p haskell.packages.ghcjs.reflex-dom
[nix-shell:~]$
```
