From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Wed, 22 Feb 2017 17:38:33 +0000
Message-ID: <18315.c281743372@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-281743372
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar - do you want to remove myEnvFun because it fulfills a similar role to `nix-shell`?

@jwiegley - I had a look at your public git repo and AFAICT you mostly use `myEnvFun` for getting some binaries into your path? Please correct me if that's not accurate :) 

I think that use case would be covered by e.g.:

```
nix-shell -p clang llvm
```
