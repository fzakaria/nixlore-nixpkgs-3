From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas fails to compile
Date: Fri, 03 Jul 2015 18:59:39 +0000
Message-ID: <8614.c118409086@nixpkgs.nixlore.dev>
In-Reply-To: <8614@nixpkgs.nixlore.dev>
References: <8614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8614#issuecomment-118409086
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I don't have an /etc/nix/nix.conf

```
jchee@gratia:~/packages/dotfiles$ ls /etc/nix/nix.conf
ls: cannot access /etc/nix/nix.conf: No such file or directory
jchee@gratia:~/packages/dotfiles$ find /nix -iname 'nix.conf'
jchee@gratia:~/packages/dotfiles$ 
```

My .nixpkgs/config.nix is here: https://raw.githubusercontent.com/cheecheeo/dotfiles/master/DOTnixpkgsSLASHconfig.nix
