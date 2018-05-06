From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow nixos-rebuild (1h+) for XMonad
Date: Sun, 06 May 2018 10:41:16 +0000
Message-ID: <34208.c386869974@nixpkgs.nixlore.dev>
In-Reply-To: <34208@nixpkgs.nixlore.dev>
References: <34208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34208#issuecomment-386869974
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've copied my config to a VM, booted with the Nixos minimal image, and the install was significantly quicker. 

Running `nixos-rebuild --upgrade switch` now returns instantly (probably because it installed the latest packages from the install script?).

Anyway, super grateful this is fixed :).
