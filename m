From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Fri, 02 Feb 2018 22:55:31 +0000
Message-ID: <34387.c362732849@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362732849
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if I confuse things further but for some reason I can't build this package locally at all. I'm trying to build from a local checkout @ 57b01b1bcf77fc86b82f84e3c0d4904e2464a1b1 as per https://hydra.nixos.org/build/68286564#tabs-buildinputs

It's not deterministic but so far I triggered:

- the error from Hydra
- [giac-1.2.3.47.p0.log](https://github.com/NixOS/nixpkgs/files/1691029/giac-1.2.3.47.p0.log)
- [giac-1.2.3.47.p0.log](https://github.com/NixOS/nixpkgs/files/1691030/giac-1.2.3.47.p0.log)
- [singular-4.1.0p3.p0.log](https://github.com/NixOS/nixpkgs/files/1691032/singular-4.1.0p3.p0.log)
- [singular-4.1.0p3.p0.log](https://github.com/NixOS/nixpkgs/files/1691033/singular-4.1.0p3.p0.log)
- [singular-4.1.0p3.p0.log](https://github.com/NixOS/nixpkgs/files/1691034/singular-4.1.0p3.p0.log)

Sadly I have no idea what is it about my system that triggers those or what are the steps to reproduce. But perhaps someone can discern a common pattern that would relate to the error on Hydra?
Also please let me know if I can provide any further information to help debug this (or if I'm doing something dumb and/or it might be completely separate issue).
