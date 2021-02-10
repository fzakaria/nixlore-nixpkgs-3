From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what callPackage does and its preconditions
Date: Wed, 10 Feb 2021 16:57:43 +0000
Message-ID: <36354.c776859596@nixpkgs.nixlore.dev>
In-Reply-To: <36354@nixpkgs.nixlore.dev>
References: <36354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36354#issuecomment-776859596
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just documenting this as I got confused as well:
```text
$ nix repl <nixpkgs>

nix-repl> callPackages
«lambda @ /nix/store/w..q-nixos-20.09.2624.1eff582e7ea/nixos/lib/customisation.nix:127:32»

nix-repl> callPackage    
«lambda @ /nix/store/w..q-nixos-20.09.2624.1eff582e7ea/nixos/lib/customisation.nix:117:31»
```
https://github.com/NixOS/nixpkgs/blob/a6218c058b3e994779147dd7286606c750be7d73/lib/customisation.nix#L96-L139
