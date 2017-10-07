From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use gcc7?
Date: Sat, 07 Oct 2017 04:30:56 +0000
Message-ID: <30179.c334909709@nixpkgs.nixlore.dev>
In-Reply-To: <30179@nixpkgs.nixlore.dev>
References: <30179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30179#issuecomment-334909709
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe run the following as root:

``` shell
nix-channel --add https://nixos.org/channels/nixos-17.09 nixos
nixos-rebuild switch --upgrade
```

I got this from https://nixos.org/nixos/manual/index.html#sec-upgrading.
