From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System switching overwrites user-set autorepeat
Date: Fri, 26 Feb 2016 03:26:14 +0000
Message-ID: <9364.c189095294@nixpkgs.nixlore.dev>
In-Reply-To: <9364@nixpkgs.nixlore.dev>
References: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364#issuecomment-189095294
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service I wrote has:

``` nix
{
   after = [ "display-manager.service" ];
}
```

So I don't know why it can't open the display. :disappointed:
