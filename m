From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Fri, 29 Jul 2016 22:58:47 +0000
Message-ID: <15653.c236314198@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-236314198
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me:

```
~ > systemctl --user --no-pager
UNIT                           LOAD   ACTIVE SUB     DESCRIPTION
~ > nixos-version
16.09pre85931.125ffff (Flounder)
~ > nix-env --version 
nix-env (Nix) 1.11.2
```

Can we close this?
