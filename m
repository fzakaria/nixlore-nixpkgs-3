From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 20:47:36 +0000
Message-ID: <56273.c466815356@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466815356
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I am not so fit with sed regex patterns and not with the nix language to get that adapted, I only try to package that because I could not get the binaries running that they provide.

I don't know which is easier I tried to do the patchelf stuff on it but the furthest it got was that:
```
$ patchelf --print-interpreter ga-client 
Symbol’s function definition is void: cat
```
and the wiki page didn't describe how you could solve that. I mean it would be better to have nix package in the nixos repos for it, so investing time to build it would probably better, but if that's easier to do and there is no big interest in getting that into nixos maybe that would be the easier approach?

I don't mind investing a bit time in trying to get that run, but I am a bit stuck here and you getting not concrete enough to get over this step.
