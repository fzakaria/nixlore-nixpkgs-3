From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda doesn't build in master
Date: Tue, 19 Nov 2019 21:54:35 +0000
Message-ID: <57746.c555733415@nixpkgs.nixlore.dev>
In-Reply-To: <57746@nixpkgs.nixlore.dev>
References: <57746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57746#issuecomment-555733415
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a Nix newbie. I have this very problem on Ubuntu 18.04.1 doing
```
nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [pkgs.Agda])"
```
Is it supposed to work at this point or not? More sophisticated scripts as the one shown copuple comments above looks scary to me. I'd prefer something simpler...
