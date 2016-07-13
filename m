From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Emacs configuration
Date: Wed, 13 Jul 2016 14:29:36 +0000
Message-ID: <13217.c232372894@nixpkgs.nixlore.dev>
In-Reply-To: <13217@nixpkgs.nixlore.dev>
References: <13217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13217#issuecomment-232372894
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl @DamienCassou Where are you two getting `services.emacs` from? I'm running NixOS 16.03, but these instructions don't work for me: 

```
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: The option `services.emacs' defined in `/etc/nixos/configuration.nix' does not exist.
```
