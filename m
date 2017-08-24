From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom editor's Git integration not working
Date: Thu, 24 Aug 2017 07:35:13 +0000
Message-ID: <28436.c324557632@nixpkgs.nixlore.dev>
In-Reply-To: <28436@nixpkgs.nixlore.dev>
References: <28436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28436#issuecomment-324557632
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 It worked! Thank you @FRidh.

For the record and a benefit of posterity, this is the whole command that installs a package from local clone:

```sh
nix-env --install --file $HOME/Projects/nixpkgs/ atom
```
