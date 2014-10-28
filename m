From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq-1.4:
Date: Tue, 28 Oct 2014 20:49:03 +0000
Message-ID: <4052.c60828830@nixpkgs.nixlore.dev>
In-Reply-To: <4052@nixpkgs.nixlore.dev>
References: <4052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4052#issuecomment-60828830
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flazz
http://nixos.org/nixos/packages.html <- search for jq there, you will find jq-1.3

#root-server
i just installed **jq-1.4 on my root-server** and there it works out of the box - but that is strange!

#laptop
on my laptop it still was broken. then i ran:
```
nix-env -e jq
nix-store --gc
nix-env -i jq
```
and it started working.

anyway, this is now fixed, although i don't understand why.

thanks
