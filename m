From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Sun, 09 Apr 2017 07:08:22 +0000
Message-ID: <24711.c292768789@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-292768789
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working Bumblebee config. It took me a few hours to debug.

https://github.com/puffnfresh/nix-files/blob/master/precision-m3800/configuration.nix#L80-L87

The problem I had was that I was specifying "nvidia" in videoDrivers.
